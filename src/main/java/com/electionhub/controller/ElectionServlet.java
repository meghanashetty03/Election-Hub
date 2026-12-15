
package com.electionhub.controller;

import com.electionhub.model.Models.*;
import com.electionhub.service.ElectionService;
import com.electionhub.storage.JsonStore;
import com.electionhub.exception.VotingException;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.nio.file.Path;
import java.time.*;
import java.util.UUID;

@WebServlet(urlPatterns = "/app", loadOnStartup = 1)
public class ElectionServlet extends HttpServlet {

    private ElectionService service;

    // Initialize the application

    @Override
    public void init() throws ServletException {

        try {

            Path path = Path.of(
                System.getProperty("user.home"),
                "election-hub-data",
                "state.json"
            );

            service = new ElectionService(
                new JsonStore(path)
            );

            service.seedAdmin(
                System.getenv("ADMIN_PASSWORD")
            );

        } catch (Exception e) {

            throw new ServletException(
                "Election Hub initialization failed.",
                e
            );
        }
    }

    // Retrieve the currently logged-in user

    private Account currentUser(
            HttpServletRequest request) {

        HttpSession session =
            request.getSession(false);

        if (session == null) {
            return null;
        }

        String id = (String)
            session.getAttribute("userId");

        return id == null
            ? null
            : service.getState().users.get(id);
    }

    // Redirect to a particular page

    private void redirect(
            HttpServletRequest request,
            HttpServletResponse response,
            String page) throws IOException {

        response.sendRedirect(
            request.getContextPath()
            + "/app?view=" + page
        );
    }

    // Retrieve form parameters

    private String param(
            HttpServletRequest request,
            String name) {

        return request.getParameter(name);
    }

    // Convert optional numerical input

    private Integer optionalInt(String value) {

        return value == null || value.isBlank()
            ? null
            : Integer.valueOf(value);
    }

    // Convert election date and time

    private long dateTime(String value) {

        return LocalDateTime.parse(value)

            .atZone(ZoneId.of("Asia/Kolkata"))

            .toInstant()

            .toEpochMilli();
    }

    // Handle GET requests

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        response.setHeader(
            "Cache-Control", "no-store"
        );

        HttpSession session = request.getSession();

        // Generate CSRF protection token

        if (session.getAttribute("csrf") == null) {

            session.setAttribute(
                "csrf",
                UUID.randomUUID().toString()
            );
        }

        Account user = currentUser(request);

        String view = request.getParameter("view");

        if (view == null) {

            view = user == null
                ? "login"
                : "dashboard";
        }

        // Protect authenticated pages

        if (user == null
                && !view.equals("register")
                && !view.equals("login")) {

            redirect(request, response, "login");

            return;
        }

        // Redirect logged-in users to dashboard

        if (user != null
                && (view.equals("login")
                    || view.equals("register"))) {

            redirect(request, response, "dashboard");

            return;
        }

        // Send required data to JSP

        request.setAttribute("view", view);

        request.setAttribute("user", user);

        request.setAttribute(
            "state", service.getState()
        );

        request.setAttribute("service", service);

        request.setAttribute(
            "message",
            session.getAttribute("message")
        );

        session.removeAttribute("message");

        request.getRequestDispatcher(
            "/WEB-INF/views/portal.jsp"
        ).forward(request, response);
    }

    // Handle POST requests

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws IOException {

        request.setCharacterEncoding("UTF-8");

        HttpSession session =
            request.getSession(false);

        // Validate CSRF token

        if (session == null

                || session.getAttribute("csrf") == null

                || !session.getAttribute("csrf").equals(
                    request.getParameter("csrf"))) {

            response.sendError(403);

            return;
        }

        String action = param(request, "action");

        Account user = currentUser(request);

        String next = user == null
            ? "login"
            : "dashboard";

        try {

            if (action == null) {

                throw new VotingException(
                    "Invalid request."
                );
            }

            switch (action) {

                // LOGIN

                case "login" -> {

                    Account account = service.login(

                        param(request, "email"),

                        param(request, "password")
                    );

                    request.changeSessionId();

                    session.setAttribute(
                        "userId",
                        account.id
                    );

                    session.setAttribute(
                        "csrf",
                        UUID.randomUUID().toString()
                    );

                    next = "dashboard";
                }

                // REGISTRATION

                case "register" -> {

                    if (user != null) {

                        throw new VotingException(
                            "Log out first."
                        );
                    }

                    next = "register";

                    Account account = new Account();

                    account.name =
                        param(request, "name");

                    account.email =
                        param(request, "email");

                    account.department =
                        param(request, "department");

                    account.type = VoterType.valueOf(
                        param(request, "type")
                    );

                    account.semester = optionalInt(
                        param(request, "semester")
                    );

                    service.register(

                        account,

                        param(request, "password")
                    );

                    session.setAttribute(

                        "message",

                        "Registration successful. "
                        + "Await admin approval."
                    );

                    next = "login";
                }

                // LOGOUT

                case "logout" -> {

                    session.invalidate();

                    redirect(
                        request,
                        response,
                        "login"
                    );

                    return;
                }

                // ADMIN APPROVES VOTER

                case "approve" -> {

                    requireAdmin(user);

                    service.approveVoter(

                        user.id,

                        param(request, "voterId")
                    );

                    session.setAttribute(

                        "message",

                        "Voter approved successfully."
                    );
                }

                // ADMIN CREATES ELECTION

                case "create" -> {

                    requireAdmin(user);

                    Election election = new Election();

                    election.title =
                        param(request, "title");

                    election.description =
                        param(request, "description");

                    election.category =
                        param(request, "category");

                    election.eligibleType =
                        VoterType.valueOf(
                            param(request, "eligibleType")
                        );

                    election.department =
                        param(request, "department");

                    election.semester = optionalInt(
                        param(request, "semester")
                    );

                    election.startTime = dateTime(
                        param(request, "startTime")
                    );

                    election.endTime = dateTime(
                        param(request, "endTime")
                    );

                    service.createElection(
                        user.id,
                        election
                    );

                    session.setAttribute(

                        "message",

                        "Election created successfully."
                    );
                }

                // ADMIN ADDS CANDIDATES

                case "candidate" -> {

                    requireAdmin(user);

                    Candidate candidate =
                        new Candidate();

                    candidate.electionId =
                        param(request, "electionId");

                    candidate.name =
                        param(request, "name");

                    candidate.manifesto =
                        param(request, "manifesto");

                    service.addCandidate(
                        user.id,
                        candidate
                    );

                    session.setAttribute(

                        "message",

                        "Candidate added successfully."
                    );
                }

                // VOTER CASTS VOTE

                case "vote" -> {

                    if (user == null
                            || user.role != Role.VOTER) {

                        throw new VotingException(
                            "Access denied."
                        );
                    }

                    service.castVote(

                        user.id,

                        param(request, "electionId"),

                        param(request, "candidateId")
                    );

                    session.setAttribute(

                        "message",

                        "Your vote has been recorded!"
                    );
                }

                // ADMIN PUBLISHES RESULTS

                case "publish" -> {

                    requireAdmin(user);

                    service.publishResults(

                        user.id,

                        param(request, "electionId")
                    );

                    session.setAttribute(

                        "message",

                        "Results published successfully."
                    );
                }

                // INVALID ACTION

                default -> throw new VotingException(
                    "Invalid action."
                );
            }

        } catch (VotingException e) {

            session.setAttribute(
                "message",
                e.getMessage()
            );

        } catch (RuntimeException e) {

            session.setAttribute(
                "message",
                "Invalid input."
            );

        } catch (IOException e) {

            getServletContext().log(
                "Storage update failed",
                e
            );

            session.setAttribute(
                "message",
                "Unable to save changes."
            );
        }

        redirect(request, response, next);
    }

    // Verify administrator permissions

    private void requireAdmin(Account user) {

        if (user == null
                || user.role != Role.ADMIN) {

            throw new VotingException(
                "Access denied."
            );
        }
    }
}
