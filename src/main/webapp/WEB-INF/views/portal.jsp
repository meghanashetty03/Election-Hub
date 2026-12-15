
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.electionhub.model.Models.*" %>
<%@ page import="com.electionhub.service.ElectionService" %>
<%@ page import="java.util.*,java.time.*,java.time.format.*" %>

<%!
    private String esc(Object value) {

        if (value == null) return "";

        return value.toString()
            .replace("&", "&amp;")
            .replace("<", "&lt;")
            .replace(">", "&gt;")
            .replace("\"", "&quot;")
            .replace("'", "&#39;");
    }

    private String formatTime(long time) {

        return Instant.ofEpochMilli(time)
            .atZone(ZoneId.of("Asia/Kolkata"))
            .format(DateTimeFormatter.ofPattern(
                "dd MMM yyyy, hh:mm a"
            ));
    }
%>

<%
    String base = request.getContextPath();

    String view =
        (String) request.getAttribute("view");

    Account user =
        (Account) request.getAttribute("user");

    State state =
        (State) request.getAttribute("state");

    ElectionService service =
        (ElectionService) request.getAttribute("service");

    String csrf = esc(session.getAttribute("csrf"));

    String message =
        (String) request.getAttribute("message");

    boolean admin =
        user != null && user.role == Role.ADMIN;
%>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width,initial-scale=1">

    <title>Election Hub — Campus Portal</title>

    <link rel="stylesheet"
          href="<%=base%>/assets/css/style.css">

    <script defer
        src="<%=base%>/assets/js/main.js">
    </script>

</head>

<body>

<% if (message != null) { %>

    <div class="toast" role="status">

        <span class="toast-icon">i</span>

        <span><%=esc(message)%></span>

        <button type="button"
                class="toast-close"
                aria-label="Close notification">

            ×

        </button>

    </div>

<% } %>

<!-- LOGIN AND REGISTRATION -->

<% if (user == null) { %>

<div class="auth-layout">

    <aside class="auth-banner">

        <a class="brand light-brand"
           href="<%=base%>/">

            <span class="brand-icon">✓</span>
            ElectionHub.

        </a>

        <div class="auth-illustration">

            <div class="auth-symbol">✓</div>

        </div>

        <div>

            <div class="eyebrow">
                CAMPUS DEMOCRACY
            </div>

            <h1>
                Leadership begins
                with your vote.
            </h1>

            <p>
                Choose your representatives.
                Shape your campus.
                Make every vote count.
            </p>

        </div>

        <div class="auth-footer">

            Election Hub • Campus Election Platform

        </div>

    </aside>

    <main class="auth-panel">

        <a class="back-link"
           href="<%=base%>/">

            ← Back to home

        </a>

        <% if ("register".equals(view)) { %>

            <div class="auth-heading">

                <span class="eyebrow">JOIN YOUR CAMPUS</span>

                <h2>Create your account</h2>

                <p>
                    Register to participate in campus elections.
                </p>

            </div>

            <form method="post"
                  action="<%=base%>/app">

                <input type="hidden"
                       name="csrf"
                       value="<%=csrf%>">

                <input type="hidden"
                       name="action"
                       value="register">

                <label for="name">Full name</label>

                <input id="name"
                       name="name"
                       placeholder="Enter your full name"
                       maxlength="100"
                       required>

                <label for="email">College email</label>

                <input id="email"
                       type="email"
                       name="email"
                       placeholder="name@college.edu"
                       maxlength="150"
                       required>

                <label for="password">Password</label>

                <div class="password-field">

                    <input id="password"
                           type="password"
                           name="password"
                           placeholder="At least 8 characters"
                           minlength="8"
                           autocomplete="new-password"
                           required>

                    <button type="button"
                            class="password-toggle">

                        Show

                    </button>

                </div>

                <label for="type">I am a</label>

                <select id="type" name="type">

                    <option value="STUDENT">
                        Student
                    </option>

                    <option value="FACULTY">
                        Faculty
                    </option>

                </select>

                <div class="form-grid">

                    <div>

                        <label for="department">
                            Department
                        </label>

                        <select id="department"
                                name="department"
                                required>

                            <option value="">
                                Select department
                            </option>

                            <option>CSE</option>
                            <option>ISE</option>
                            <option>CSBS</option>
                            <option>ECE</option>
                            <option>AIML</option>
                            <option>CSD</option>
                            <option>AIDS</option>
                            <option>Other</option>

                        </select>

                    </div>

                    <div id="semester-field">

                        <label for="semester">
                            Semester
                        </label>

                        <select id="semester"
                                name="semester">

                            <option value="">Select semester</option>

                            <% for (int i = 1; i <= 8; i++) { %>

                                <option value="<%=i%>">
                                    Semester <%=i%>
                                </option>

                            <% } %>

                        </select>

                    </div>

                </div>

                <div class="info-box">

                    Your account must be approved by
                    an administrator before you can vote.

                </div>

                <button class="btn full">

                    Create account →

                </button>

            </form>

            <p class="auth-switch">

                Already have an account?

                <a href="?view=login">Sign in</a>

            </p>

        <% } else { %>

            <div class="auth-heading">

                <span class="eyebrow">WELCOME BACK</span>

                <h2>Sign in to Election Hub</h2>

                <p>
                    Enter your credentials to access your workspace.
                </p>

            </div>

            <form method="post"
                  action="<%=base%>/app">

                <input type="hidden"
                       name="csrf"
                       value="<%=csrf%>">

                <input type="hidden"
                       name="action"
                       value="login">

                <label for="login-email">

                    Email address

                </label>

                <input id="login-email"
                       name="email"
                       type="email"
                       placeholder="name@college.edu"
                       autocomplete="username"
                       required>

                <label for="login-password">

                    Password

                </label>

                <div class="password-field">

                    <input id="login-password"
                           name="password"
                           type="password"
                           placeholder="Enter your password"
                           autocomplete="current-password"
                           required>

                    <button type="button"
                            class="password-toggle">

                        Show

                    </button>

                </div>

                <button class="btn full">

                    Sign in →

                </button>

            </form>

            <p class="auth-switch">

                New to Election Hub?

                <a href="?view=register">

                    Create an account

                </a>

            </p>

            <div class="info-box">

                Administrators, students and faculty
                can sign in using this page.

            </div>

        <% } %>

    </main>

</div>

<% } else { %>

<!-- CALCULATE DASHBOARD STATISTICS -->

<%
    List<Election> visible = state.elections.stream()
        .filter(e -> admin || service.isEligible(user, e))
        .toList();

    long active = visible.stream()
        .filter(e -> "ACTIVE".equals(e.getStatus()))
        .count();

    long upcoming = visible.stream()
        .filter(e -> "UPCOMING".equals(e.getStatus()))
        .count();

    long completed = visible.stream()
        .filter(e -> "COMPLETED".equals(e.getStatus()))
        .count();

    long totalVoters = state.users.values().stream()
        .filter(a -> a.role == Role.VOTER)
        .count();

    long pendingVoters = state.users.values().stream()
        .filter(a -> a.role == Role.VOTER && !a.approved)
        .count();

    long votedCount = visible.stream()
        .filter(e -> service.hasVoted(state, user.id, e.id))
        .count();
%>

<!-- DASHBOARD SIDEBAR -->

<div class="dashboard-layout">

    <aside class="sidebar" id="sidebar">

        <a class="brand light-brand"
           href="<%=base%>/">

            <span class="brand-icon">✓</span>
            ElectionHub.

        </a>

        <div class="sidebar-label">

            <%=admin ? "ADMIN WORKSPACE" : "VOTER WORKSPACE"%>

        </div>

        <nav class="sidebar-nav">

            <a href="#overview" class="nav-item active-nav">

                <span>▦</span>
                Overview

            </a>

            <a href="#elections" class="nav-item">

                <span>▤</span>
                <%=admin ? "Manage elections" : "My elections"%>

            </a>

            <% if (admin) { %>

                <a href="#create" class="nav-item">

                    <span>＋</span>
                    Create election

                </a>

                <a href="#voters" class="nav-item">

                    <span>♙</span>
                    Manage voters

                    <% if (pendingVoters > 0) { %>

                        <span class="nav-count">
                            <%=pendingVoters%>
                        </span>

                    <% } %>

                </a>

            <% } %>

            <a href="#results" class="nav-item">

                <span>↗</span>
                Election results

            </a>

        </nav>

        <div class="sidebar-bottom">

            <div class="sidebar-profile">

                <div class="avatar">

                    <%=esc(user.name.substring(0,1).toUpperCase(Locale.ROOT))%>

                </div>

                <div>

                    <strong><%=esc(user.name)%></strong>

                    <small>

                        <%=admin
                            ? "Administrator"
                            : esc(user.type)%>

                    </small>

                </div>

            </div>

            <form method="post"
                  action="<%=base%>/app">

                <input type="hidden"
                       name="csrf"
                       value="<%=csrf%>">

                <input type="hidden"
                       name="action"
                       value="logout">

                <button class="logout-btn">

                    ↪ Sign out

                </button>

            </form>

        </div>

    </aside>

    <!-- MAIN DASHBOARD -->

    <div class="dashboard-main">

        <header class="topbar">

            <div class="topbar-left">

                <button id="menu-toggle"
                        type="button"
                        class="menu-toggle"
                        aria-label="Toggle menu">

                    ☰

                </button>

                <div>

                    <small>Workspace / Dashboard</small>

                    <strong>

                        <%=admin ? "Admin portal" : "Voter portal"%>

                    </strong>

                </div>

            </div>

            <div class="topbar-right">

                <span class="today-date"></span>

                <div class="avatar small-avatar">

                    <%=esc(user.name.substring(0,1).toUpperCase(Locale.ROOT))%>

                </div>

            </div>

        </header>

        <main class="workspace">

            <!-- OVERVIEW -->

            <section id="overview">

                <div class="welcome">

                    <div class="welcome-content">

                        <span class="eyebrow">

                            <%=admin
                                ? "ELECTION MANAGEMENT"
                                : "YOUR CAMPUS. YOUR VOICE."%>

                        </span>

                        <h1>

                            Welcome, <%=esc(user.name)%>!

                        </h1>

                        <p>

                            <%=admin
                                ? "Manage your campus elections from one powerful workspace."
                                : "Your voice has the power to shape your campus."%>

                        </p>

                        <a class="btn btn-white"
                           href="<%=admin ? "#create" : "#elections"%>">

                            <%=admin
                                ? "+ Create election"
                                : "Explore elections →"%>

                        </a>

                    </div>

                    <div class="welcome-art">✓</div>

                </div>

                <div class="stats-grid">

                    <article class="stat-card">

                        <div class="stat-icon">▦</div>

                        <p>Total elections</p>

                        <h2 class="stat-number">

                            <%=visible.size()%>

                        </h2>

                        <small>All available events</small>

                    </article>

                    <article class="stat-card">

                        <div class="stat-icon green">◉</div>

                        <p>Active elections</p>

                        <h2 class="stat-number">

                            <%=active%>

                        </h2>

                        <small>Voting is open</small>

                    </article>

                    <article class="stat-card">

                        <div class="stat-icon violet">♙</div>

                        <p>

                            <%=admin
                                ? "Registered voters"
                                : "Votes cast"%>

                        </p>

                        <h2 class="stat-number">

                            <%=admin ? totalVoters : votedCount%>

                        </h2>

                        <small>

                            <%=admin
                                ? "Campus participation"
                                : "Your participation"%>

                        </small>

                    </article>

                    <article class="stat-card">

                        <div class="stat-icon amber">◷</div>

                        <p>

                            <%=admin
                                ? "Completed elections"
                                : "Upcoming elections"%>

                        </p>

                        <h2 class="stat-number">

                            <%=admin ? completed : upcoming%>

                        </h2>

                        <small>

                            <%=admin
                                ? "Closed events"
                                : "Future events"%>

                        </small>

                    </article>

                </div>

                <% if (!admin && !user.approved) { %>

                    <div class="warning-box">

                        <strong>Account approval pending</strong>

                        <p>
                            An administrator must approve your
                            account before you can participate.
                        </p>

                    </div>

                <% } %>

            </section>

            <!-- ADMIN CREATE ELECTION -->

            <% if (admin) { %>

            <section class="dashboard-section" id="create">

                <div class="section-title">

                    <div>

                        <span class="eyebrow">ADMINISTRATION</span>

                        <h2>Create an election</h2>

                        <p>
                            Configure a new campus election event.
                        </p>

                    </div>

                </div>

                <article class="card">

                    <form method="post"
                          action="<%=base%>/app"
                          id="create-election-form">

                        <input type="hidden"
                               name="csrf"
                               value="<%=csrf%>">

                        <input type="hidden"
                               name="action"
                               value="create">

                        <div class="form-grid">

                            <div>

                                <label>Election title</label>

                                <input name="title"
                                       placeholder="CSE CR Election"
                                       maxlength="150"
                                       required>

                            </div>

                            <div>

                                <label>Category</label>

                                <select name="category">

                                    <option>Class Representative</option>
                                    <option>Student Council</option>
                                    <option>Club President</option>
                                    <option>Club Advisor</option>
                                    <option>Department Representative</option>

                                </select>

                            </div>

                        </div>

                        <label>Election description</label>

                        <textarea name="description"
                                  maxlength="2000"
                                  placeholder="Describe the purpose of this election"></textarea>

                        <div class="form-grid three-columns">

                            <div>

                                <label>Eligible voters</label>

                                <select name="eligibleType"
                                        id="eligible-type">

                                    <option value="ALL">Everyone</option>

                                    <option value="STUDENT">Students</option>

                                    <option value="FACULTY">Faculty</option>

                                </select>

                            </div>

                            <div>

                                <label>Department</label>

                                <select name="department">

                                    <option value="">All departments</option>

                                    <option>CSE</option>
                                    <option>ISE</option>
                                    <option>AIML</option>
                                    <option>ECE</option>
                                    <option>EEE</option>
                                    <option>Mechanical</option>
                                    <option>Civil</option>
                                    <option>Other</option>

                                </select>

                            </div>

                            <div>

                                <label>Semester</label>

                                <select name="semester"
                                        id="eligible-semester">

                                    <option value="">All semesters</option>

                                    <% for (int i = 1; i <= 8; i++) { %>

                                        <option value="<%=i%>">
                                            Semester <%=i%>
                                        </option>

                                    <% } %>

                                </select>

                            </div>

                        </div>

                        <div class="form-grid">

                            <div>

                                <label>Start date and time (IST)</label>

                                <input type="datetime-local"
                                       name="startTime"
                                       required>

                            </div>

                            <div>

                                <label>End date and time (IST)</label>

                                <input type="datetime-local"
                                       name="endTime"
                                       required>

                            </div>

                        </div>

                        <div class="info-box">

                            Add all candidates before the election
                            start time. Voting opens automatically
                            according to the schedule.

                        </div>

                        <button class="btn">

                            + Create election

                        </button>

                    </form>

                </article>

            </section>

            <!-- ADMIN MANAGE VOTERS -->

            <section class="dashboard-section" id="voters">

                <div class="section-title">

                    <div>

                        <span class="eyebrow">USER MANAGEMENT</span>

                        <h2>Manage voters</h2>

                        <p>
                            Review registered student and faculty accounts.
                        </p>

                    </div>

                </div>

                <article class="card table-card">

                    <% if (totalVoters == 0) { %>

                        <div class="empty-state">

                            <div class="empty-icon">♙</div>

                            <h3>No registered voters</h3>

                            <p>
                                Registered accounts will appear here.
                            </p>

                        </div>

                    <% } else { %>

                    <div class="table-scroll">

                        <table>

                            <thead>

                                <tr>

                                    <th>Voter</th>
                                    <th>Type</th>
                                    <th>Department</th>
                                    <th>Semester</th>
                                    <th>Status</th>
                                    <th>Action</th>

                                </tr>

                            </thead>

                            <tbody>

                            <% for (Account voter : state.users.values()) {

                                if (voter.role != Role.VOTER) continue;
                            %>

                                <tr>

                                    <td>

                                        <strong>

                                            <%=esc(voter.name)%>

                                        </strong>

                                        <small>

                                            <%=esc(voter.email)%>

                                        </small>

                                    </td>

                                    <td><%=esc(voter.type)%></td>

                                    <td><%=esc(voter.department)%></td>

                                    <td>

                                        <%=voter.semester == null
                                            ? "—"
                                            : voter.semester%>

                                    </td>

                                    <td>

                                        <span class="status <%=voter.approved
                                            ? "active"
                                            : "upcoming"%>">

                                            <%=voter.approved
                                                ? "Approved"
                                                : "Pending"%>

                                        </span>

                                    </td>

                                    <td>

                                        <% if (!voter.approved) { %>

                                            <form method="post"
                                                  action="<%=base%>/app">

                                                <input type="hidden"
                                                       name="csrf"
                                                       value="<%=csrf%>">

                                                <input type="hidden"
                                                       name="action"
                                                       value="approve">

                                                <input type="hidden"
                                                       name="voterId"
                                                       value="<%=esc(voter.id)%>">

                                                <button class="btn btn-small">

                                                    Approve

                                                </button>

                                            </form>

                                        <% } else { %>

                                            <span class="success-text">

                                                Verified ✓

                                            </span>

                                        <% } %>

                                    </td>

                                </tr>

                            <% } %>

                            </tbody>

                        </table>

                    </div>

                    <% } %>

                </article>

            </section>

            <% } %>

            <!-- ELECTION MANAGEMENT AND VOTING -->

            <section class="dashboard-section" id="elections">

                <div class="section-title">

                    <div>

                        <span class="eyebrow">CAMPUS EVENTS</span>

                        <h2>

                            <%=admin
                                ? "Manage elections"
                                : "My elections"%>

                        </h2>

                        <p>

                            <%=admin
                                ? "Manage events, schedules and candidates."
                                : "Discover elections you are eligible to participate in."%>

                        </p>

                    </div>

                </div>

                <div class="filter-bar">

                    <button type="button"
                            class="filter-btn selected-filter"
                            data-filter="ALL">

                        All elections

                    </button>

                    <button type="button"
                            class="filter-btn"
                            data-filter="ACTIVE">

                        Active

                    </button>

                    <button type="button"
                            class="filter-btn"
                            data-filter="UPCOMING">

                        Upcoming

                    </button>

                    <button type="button"
                            class="filter-btn"
                            data-filter="COMPLETED">

                        Completed

                    </button>

                </div>

                <% if (visible.isEmpty()) { %>

                    <div class="card empty-state">

                        <div class="empty-icon">▤</div>

                        <h3>No elections available</h3>

                        <p>

                            <%=admin
                                ? "Create your first campus election."
                                : "Eligible elections will appear here."%>

                        </p>

                    </div>

                <% } %>

                <div class="election-grid">

                <% for (Election election : visible) {

                    List<Candidate> candidates =
                        state.candidates.stream()
                        .filter(c -> c.electionId.equals(election.id))
                        .toList();

                    String status = election.getStatus();

                    boolean voted = service.hasVoted(
                        state, user.id, election.id
                    );

                    long participation = state.votes.stream()
                        .filter(v -> v.electionId.equals(election.id))
                        .count();
                %>

                    <article class="card election-card"
                             data-status="<%=status%>">

                        <div class="election-cover">

                            <div class="cover-symbol">✓</div>

                            <span class="status <%=status.toLowerCase(Locale.ROOT)%>">

                                <%=status%>

                            </span>

                        </div>

                        <div class="election-body">

                            <span class="eyebrow">

                                <%=esc(election.category)%>

                            </span>

                            <h3><%=esc(election.title)%></h3>

                            <p><%=esc(election.description)%></p>

                            <div class="election-meta">

                                <span>

                                    ♙ <%=candidates.size()%> candidates

                                </span>

                                <span>

                                    ◎ <%=esc(election.eligibleType)%>

                                </span>

                            </div>

                            <div class="schedule">

                                <small>

                                    Starts: <%=formatTime(election.startTime)%>

                                </small>

                                <small>

                                    Ends: <%=formatTime(election.endTime)%>

                                </small>

                            </div>

                            <% if ("ACTIVE".equals(status)) { %>

                                <div class="countdown"
                                     data-end="<%=election.endTime%>">

                                    Calculating time...

                                </div>

                            <% } %>

                            <% if (admin) { %>

                                <div class="participation-count">

                                    Votes cast:
                                    <strong><%=participation%></strong>

                                </div>

                                <h4>Candidates</h4>

                                <% if (candidates.isEmpty()) { %>

                                    <p class="muted">
                                        No candidates added yet.
                                    </p>

                                <% } %>

                                <% for (Candidate c : candidates) { %>

                                    <div class="candidate-summary">

                                        <div class="avatar">

                                            <%=esc(c.name.substring(0,1).toUpperCase(Locale.ROOT))%>

                                        </div>

                                        <div>

                                            <strong><%=esc(c.name)%></strong>

                                            <small><%=esc(c.manifesto)%></small>

                                        </div>

                                    </div>

                                <% } %>

                                <% if ("UPCOMING".equals(status)) { %>

                                    <details class="add-candidate">

                                        <summary>+ Add candidate</summary>

                                        <form method="post"
                                              action="<%=base%>/app">

                                            <input type="hidden"
                                                   name="csrf"
                                                   value="<%=csrf%>">

                                            <input type="hidden"
                                                   name="action"
                                                   value="candidate">

                                            <input type="hidden"
                                                   name="electionId"
                                                   value="<%=esc(election.id)%>">

                                            <label>Candidate name</label>

                                            <input name="name"
                                                   maxlength="100"
                                                   required>

                                            <label>Manifesto</label>

                                            <textarea name="manifesto"
                                                      maxlength="2000"></textarea>

                                            <button class="btn full">

                                                Add candidate

                                            </button>

                                        </form>

                                    </details>

                                <% } %>

                                <% if ("COMPLETED".equals(status)
                                        && !election.published) { %>

                                    <form method="post"
                                          action="<%=base%>/app">

                                        <input type="hidden"
                                               name="csrf"
                                               value="<%=csrf%>">

                                        <input type="hidden"
                                               name="action"
                                               value="publish">

                                        <input type="hidden"
                                               name="electionId"
                                               value="<%=esc(election.id)%>">

                                        <button class="btn full">

                                            Publish results

                                        </button>

                                    </form>

                                <% } else if (election.published) { %>

                                    <a href="#results"
                                       class="btn btn-secondary full">

                                        View results →

                                    </a>

                                <% } %>

                            <% } else if (voted) { %>

                                <div class="success-box">

                                    ✓ You have already voted.

                                </div>

                            <% } else if ("ACTIVE".equals(status)
                                        && !candidates.isEmpty()) { %>

                                <form method="post"
                                      action="<%=base%>/app"
                                      class="vote-form">

                                    <input type="hidden"
                                           name="csrf"
                                           value="<%=csrf%>">

                                    <input type="hidden"
                                           name="action"
                                           value="vote">

                                    <input type="hidden"
                                           name="electionId"
                                           value="<%=esc(election.id)%>">

                                    <h4>Select your candidate</h4>

                                    <% for (Candidate c : candidates) { %>

                                        <label class="candidate-option">

                                            <input type="radio"
                                                   name="candidateId"
                                                   value="<%=esc(c.id)%>"
                                                   required>

                                            <span class="avatar">

                                                <%=esc(c.name.substring(0,1).toUpperCase(Locale.ROOT))%>

                                            </span>

                                            <span class="candidate-info">

                                                <strong>

                                                    <%=esc(c.name)%>

                                                </strong>

                                                <small>

                                                    <%=esc(c.manifesto)%>

                                                </small>

                                            </span>

                                        </label>

                                    <% } %>

                                    <button class="btn full">

                                        Confirm vote →

                                    </button>

                                </form>

                            <% } else if ("UPCOMING".equals(status)) { %>

                                <div class="info-box">

                                    Voting has not started yet.

                                </div>

                            <% } else if ("COMPLETED".equals(status)) { %>

                                <div class="info-box">

                                    Voting has ended.

                                </div>

                            <% } else { %>

                                <div class="info-box">

                                    No candidates are available.

                                </div>

                            <% } %>

                        </div>

                    </article>

                <% } %>

                </div>

                <div id="filter-empty"
                     class="card empty-state"
                     hidden>

                    No elections match this filter.

                </div>

            </section>

            <!-- ELECTION RESULTS -->

            <section class="dashboard-section" id="results">

                <div class="section-title">

                    <div>

                        <span class="eyebrow">ELECTION ANALYTICS</span>

                        <h2>Election results</h2>

                        <p>
                            Discover winners and vote distributions.
                        </p>

                    </div>

                </div>

                <%
                    boolean hasResults = false;

                    for (Election election : visible) {

                        if (!"COMPLETED".equals(election.getStatus())
                                || (!admin && !election.published)) {

                            continue;
                        }

                        hasResults = true;

                        Map<String, Long> counts =
                            service.getResults(state, election.id);

                        long total = counts.values().stream()
                            .mapToLong(Long::longValue)
                            .sum();

                        long max = counts.values().stream()
                            .mapToLong(Long::longValue)
                            .max()
                            .orElse(0);

                        List<Candidate> resultCandidates =
                            state.candidates.stream()
                            .filter(c -> c.electionId.equals(election.id))
                            .sorted(Comparator.comparingLong(
                                (Candidate c) ->
                                    counts.getOrDefault(c.id,0L)
                            ).reversed())
                            .toList();

                        List<String> winners =
                            resultCandidates.stream()
                            .filter(c -> max > 0 &&
                                counts.getOrDefault(c.id,0L) == max)
                            .map(c -> c.name)
                            .toList();

                        long eligible = state.users.values().stream()
                            .filter(a -> service.isEligible(a,election))
                            .count();

                        double turnout = eligible == 0
                            ? 0
                            : total * 100.0 / eligible;
                %>

                <article class="card result-card">

                    <div class="result-header">

                        <h3><%=esc(election.title)%></h3>

                        <span class="status <%=election.published
                            ? "active"
                            : "upcoming"%>">

                            <%=election.published
                                ? "Published"
                                : "Admin preview"%>

                        </span>

                    </div>

                    <div class="winner-banner">

                        <div class="winner-icon">★</div>

                        <div>

                            <span class="eyebrow">

                                <%=winners.size() > 1
                                    ? "ELECTION TIE"
                                    : "ELECTION RESULT"%>

                            </span>

                            <h2>

                                <%=total == 0
                                    ? "No votes cast"
                                    : esc(String.join(", ", winners))%>

                            </h2>

                            <p>

                                <%=total == 0
                                    ? "No winner declared"
                                    : max + " votes for each leading candidate"%>

                            </p>

                        </div>

                    </div>

                    <div class="result-stats">

                        <div>

                            <small>Eligible voters now</small>

                            <strong><%=eligible%></strong>

                        </div>

                        <div>

                            <small>Total votes</small>

                            <strong><%=total%></strong>

                        </div>

                        <div>

                            <small>Turnout estimate</small>

                            <strong>

                                <%=String.format(Locale.ROOT,
                                    "%.1f", turnout)%>%

                            </strong>

                        </div>

                    </div>

                    <h4>Vote distribution</h4>

                    <% for (Candidate c : resultCandidates) {

                        long count =
                            counts.getOrDefault(c.id,0L);

                        double percent = total == 0
                            ? 0
                            : count * 100.0 / total;
                    %>

                        <div class="result-row">

                            <div class="result-label">

                                <strong><%=esc(c.name)%></strong>

                                <span>

                                    <%=count%> votes ·

                                    <%=String.format(Locale.ROOT,
                                        "%.1f",percent)%>%

                                </span>

                            </div>

                            <div class="progress-track">

                                <div class="progress-fill"
                                     data-width="<%=percent%>%"
                                     style="width:<%=percent%>%">

                                </div>

                            </div>

                        </div>

                    <% } %>

                </article>

                <% } %>

                <% if (!hasResults) { %>

                    <article class="card empty-state">

                        <div class="empty-icon">↗</div>

                        <h3>No results available</h3>

                        <p>
                            Results will appear after elections
                            have ended and are published.
                        </p>

                    </article>

                <% } %>

            </section>

            <footer class="dashboard-footer">

                Election Hub • Java Course Project

            </footer>

        </main>

    </div>

</div>

<!-- VOTING CONFIRMATION MODAL -->

<dialog id="vote-modal" class="modal">

    <div class="modal-icon">✓</div>

    <h2>Confirm your vote</h2>

    <p>
        You are about to submit your ballot.
    </p>

    <strong id="selected-candidate-name"></strong>

    <p>
        Your vote cannot be changed after submission.
    </p>

    <div class="modal-actions">

        <button type="button"
                id="cancel-vote"
                class="btn btn-secondary">

            Cancel

        </button>

        <button type="button"
                id="submit-vote"
                class="btn">

            Submit vote

        </button>

    </div>

</dialog>

<% } %>

</body>
</html>
