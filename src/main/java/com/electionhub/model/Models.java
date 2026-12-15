
package com.electionhub.model;

import java.time.Instant;
import java.util.*;

public final class Models {

    private Models() {}

    public enum Role {
        ADMIN, VOTER
    }

    public enum VoterType {
        STUDENT, FACULTY, ALL
    }

    public abstract static class User {

        private final String id;
        private final String name;
        private final String email;

        protected User(String id, String name, String email) {
            this.id = id;
            this.name = name;
            this.email = email;
        }

        public String getId() {
            return id;
        }

        public String getName() {
            return name;
        }

        public String getEmail() {
            return email;
        }

        public abstract Role getRole();
    }

    public static class Admin extends User {

        public Admin(String id, String name, String email) {
            super(id, name, email);
        }

        @Override
        public Role getRole() {
            return Role.ADMIN;
        }
    }

    public static class Voter extends User {

        public Voter(String id, String name, String email) {
            super(id, name, email);
        }

        @Override
        public Role getRole() {
            return Role.VOTER;
        }
    }

    public static class Account {

        public String id = UUID.randomUUID().toString();
        public String name;
        public String email;
        public String passwordHash;
        public Role role = Role.VOTER;
        public VoterType type;
        public String department;
        public Integer semester;
        public boolean approved;

        public User toUser() {
            return role == Role.ADMIN
                ? new Admin(id, name, email)
                : new Voter(id, name, email);
        }
    }

    public static class Election {

        public String id = UUID.randomUUID().toString();
        public String title;
        public String description;
        public String category;
        public VoterType eligibleType;
        public String department;
        public Integer semester;
        public long startTime;
        public long endTime;
        public boolean published;

        public String getStatus() {

            long now = Instant.now().toEpochMilli();

            if (now < startTime) {
                return "UPCOMING";
            }

            if (now >= endTime) {
                return "COMPLETED";
            }

            return "ACTIVE";
        }
    }

    public static class Candidate {

        public String id = UUID.randomUUID().toString();
        public String electionId;
        public String name;
        public String manifesto;
    }

    public static class Vote {

        public String electionId;
        public String candidateId;

        public Vote(String electionId, String candidateId) {
            this.electionId = electionId;
            this.candidateId = candidateId;
        }
    }

    public static class State {

        public Map<String, Account> users = new HashMap<>();

        public List<Election> elections = new ArrayList<>();

        public List<Candidate> candidates = new ArrayList<>();

        public Set<String> participation = new HashSet<>();

        public List<Vote> votes = new ArrayList<>();
    }
}
