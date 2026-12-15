
package com.electionhub.service;

import com.electionhub.model.Models.*;
import com.electionhub.storage.JsonStore;
import com.electionhub.exception.VotingException;

import org.mindrot.jbcrypt.BCrypt;

import java.io.IOException;
import java.util.*;
import java.nio.charset.StandardCharsets;

public class ElectionService implements VotingService {

    private final JsonStore store;

    public ElectionService(JsonStore store) {
        this.store = store;
    }

    public State getState() {
        return store.snapshot();
    }

    // Input validation

    public static String required(String value) {

        if (value == null || value.isBlank()) {
            throw new VotingException(
                "Complete all required fields."
            );
        }

        if (value.length() > 2000) {
            throw new VotingException(
                "Input is too long."
            );
        }

        return value.trim();
    }

    // Password hashing

    private static String hashPassword(String password) {

        if (password == null
                || password.length() < 8
                || password.getBytes(
                    StandardCharsets.UTF_8
                ).length > 72) {

            throw new VotingException(
                "Use a password of at least 8 characters "
                + "and at most 72 bytes."
            );
        }

        return BCrypt.hashpw(
            password,
            BCrypt.gensalt(12)
        );
    }

    // Automatically create admin account

    public void seedAdmin(String password)
            throws IOException {

        if (getState().users.values().stream()
                .anyMatch(a -> a.role == Role.ADMIN)) {
            return;
        }

        Account admin = new Account();

        admin.name = "Administrator";
        admin.email = "admin@college.edu";
        admin.passwordHash = hashPassword(password);
        admin.role = Role.ADMIN;
        admin.approved = true;

        store.update(s -> {

            if (s.users.values().stream()
                    .noneMatch(a -> a.role == Role.ADMIN)) {

                s.users.put(admin.id, admin);
            }

            return null;
        });
    }

    // Student and faculty registration

    public void register(Account account, String password)
            throws IOException {

        account.name = required(account.name);

        account.email = required(account.email)
                .toLowerCase(Locale.ROOT);

        account.department = required(account.department);

        if (!account.email.matches(
                "[^\\s@]+@[^\\s@]+\\.[^\\s@]+")) {

            throw new VotingException(
                "Enter a valid email."
            );
        }

        if (account.type == null
                || account.type == VoterType.ALL) {

            throw new VotingException(
                "Select a valid voter type."
            );
        }

        if (account.type == VoterType.STUDENT
                && (account.semester == null
                    || account.semester < 1
                    || account.semester > 8)) {

            throw new VotingException(
                "Select a valid semester."
            );
        }

        if (account.type == VoterType.FACULTY) {
            account.semester = null;
        }

        account.role = Role.VOTER;
        account.approved = false;
        account.passwordHash = hashPassword(password);

        store.update(s -> {

            boolean exists = s.users.values().stream()
                .anyMatch(a ->
                    a.email.equalsIgnoreCase(account.email)
                );

            if (exists) {

                throw new VotingException(
                    "Email already registered."
                );
            }

            s.users.put(account.id, account);

            return null;
        });
    }

    // Login authentication

    public Account login(String email, String password) {

        if (email == null
                || password == null
                || password.getBytes(
                    StandardCharsets.UTF_8
                ).length > 72) {

            throw new VotingException(
                "Invalid credentials."
            );
        }

        return getState().users.values().stream()

            .filter(a ->
                a.email.equalsIgnoreCase(email.trim())
            )

            .filter(a ->
                BCrypt.checkpw(password, a.passwordHash)
            )

            .findFirst()

            .orElseThrow(() ->
                new VotingException(
                    "Invalid email or password."
                )
            );
    }

    // Verify admin permissions

    private void requireAdmin(State s, String adminId) {

        Account account = s.users.get(adminId);

        if (account == null || account.role != Role.ADMIN) {

            throw new VotingException(
                "Access denied."
            );
        }
    }

    // Approve registered voters

    public void approveVoter(
            String adminId,
            String voterId) throws IOException {

        store.update(s -> {

            requireAdmin(s, adminId);

            Account voter = s.users.get(voterId);

            if (voter == null || voter.role != Role.VOTER) {

                throw new VotingException(
                    "Invalid voter."
                );
            }

            voter.approved = true;

            return null;
        });
    }

    // Create election

    public void createElection(
            String adminId,
            Election election) throws IOException {

        election.title = required(election.title);
        election.category = required(election.category);

        if (election.eligibleType == null
                || election.endTime <= election.startTime
                || election.startTime <=
                    System.currentTimeMillis()) {

            throw new VotingException(
                "Invalid election schedule."
            );
        }

        if (election.semester != null
                && (election.semester < 1
                    || election.semester > 8)) {

            throw new VotingException(
                "Invalid semester."
            );
        }

        if (election.eligibleType == VoterType.FACULTY
                && election.semester != null) {

            throw new VotingException(
                "Faculty elections cannot require a semester."
            );
        }

        store.update(s -> {

            requireAdmin(s, adminId);

            if (election.startTime <=
                    System.currentTimeMillis()) {

                throw new VotingException(
                    "Start time must be in the future."
                );
            }

            s.elections.add(election);

            return null;
        });
    }

    // Search election by ID

    public Election findElection(State s, String id) {

        return s.elections.stream()

            .filter(e -> e.id.equals(id))

            .findFirst()

            .orElseThrow(() ->
                new VotingException(
                    "Election not found."
                )
            );
    }

    // Method overloading

    public Election findElection(String id) {

        return findElection(getState(), id);
    }

    // Add candidates

    public void addCandidate(
            String adminId,
            Candidate candidate) throws IOException {

        candidate.name = required(candidate.name);

        store.update(s -> {

            requireAdmin(s, adminId);

            Election election = findElection(
                s, candidate.electionId
            );

            if (!election.getStatus().equals("UPCOMING")) {

                throw new VotingException(
                    "Candidates cannot be added "
                    + "after voting begins."
                );
            }

            s.candidates.add(candidate);

            return null;
        });
    }

    // Check voter eligibility

    public boolean isEligible(
            Account voter,
            Election election) {

        return voter != null

            && voter.role == Role.VOTER

            && voter.approved

            && (election.eligibleType == VoterType.ALL
                || election.eligibleType == voter.type)

            && (election.department == null
                || election.department.isBlank()
                || election.department.equalsIgnoreCase(
                    voter.department))

            && (election.semester == null
                || Objects.equals(
                    election.semester,
                    voter.semester));
    }

    // Check duplicate participation

    public boolean hasVoted(
            State s,
            String voterId,
            String electionId) {

        return s.participation.contains(
            voterId + ":" + electionId
        );
    }

    // Main voting engine

    @Override
    public void castVote(
            String voterId,
            String electionId,
            String candidateId) throws IOException {

        store.update(s -> {

            Account voter = s.users.get(voterId);

            Election election = findElection(
                s, electionId
            );

            if (!isEligible(voter, election)) {

                throw new VotingException(
                    "You are not eligible."
                );
            }

            if (!election.getStatus().equals("ACTIVE")) {

                throw new VotingException(
                    "Voting is not open."
                );
            }

            boolean validCandidate = s.candidates.stream()

                .anyMatch(c ->
                    c.id.equals(candidateId)
                    && c.electionId.equals(electionId)
                );

            if (!validCandidate) {

                throw new VotingException(
                    "Invalid candidate."
                );
            }

            String key = voterId + ":" + electionId;

            if (!s.participation.add(key)) {

                throw new VotingException(
                    "You have already voted."
                );
            }

            s.votes.add(
                new Vote(electionId, candidateId)
            );

            return null;
        });
    }

    // Calculate election results

    public Map<String, Long> getResults(
            State s,
            String electionId) {

        Map<String, Long> results =
            new LinkedHashMap<>();

        s.candidates.stream()

            .filter(c ->
                c.electionId.equals(electionId)
            )

            .forEach(c -> {

                long votes = s.votes.stream()

                    .filter(v ->
                        v.electionId.equals(electionId)
                        && v.candidateId.equals(c.id)
                    )

                    .count();

                results.put(c.id, votes);
            });

        return results;
    }

    // Publish election results

    public void publishResults(
            String adminId,
            String electionId) throws IOException {

        store.update(s -> {

            requireAdmin(s, adminId);

            Election election = findElection(
                s, electionId
            );

            if (!election.getStatus().equals("COMPLETED")) {

                throw new VotingException(
                    "Publish results after the election closes."
                );
            }

            election.published = true;

            return null;
        });
    }
}
