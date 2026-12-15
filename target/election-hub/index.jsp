
<%@ page contentType="text/html;charset=UTF-8" %>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Election Hub — Your Campus. Your Voice.</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/assets/css/style.css">

    <script defer
        src="${pageContext.request.contextPath}/assets/js/main.js">
    </script>
</head>

<body class="landing-body">

<nav class="navbar">

    <a class="brand" href="./">
        <span class="brand-icon">✓</span>
        Election<span>Hub.</span>
    </a>

    <div class="nav-links">
        <a href="#features">Features</a>
        <a href="#how-it-works">How it works</a>
        <a href="#about">About</a>
    </div>

    <a href="app?view=login" class="btn">
        Sign in →
    </a>

</nav>

<main>

    <section class="hero">

        <div class="hero-content">

            <div class="hero-tag">
                <span class="live-dot"></span>
                THE FUTURE OF CAMPUS ELECTIONS
            </div>

            <h1>
                Your campus.<br>
                Your voice.<br>
                <span>Your future.</span>
            </h1>

            <p>
                A smarter way to choose your campus leaders.
                Participate in student council, class representative
                and club elections through one digital platform.
            </p>

            <div class="actions">

                <a href="app?view=register"
                   class="btn btn-large">

                    Get started →

                </a>

                <a href="#how-it-works"
                   class="btn btn-outline">

                    Explore platform

                </a>

            </div>

            <div class="hero-trust">
                <span>✓ One vote per election</span>
                <span>✓ Verified voters</span>
            </div>

        </div>

        <div class="hero-art">

            <div class="orbit orbit-one"></div>
            <div class="orbit orbit-two"></div>

            <div class="glass-card">

                <div class="glass-top">
                    <span>Election Hub</span>
                    <span class="live-dot"></span>
                </div>

                <svg viewBox="0 0 260 240"
                     class="ballot-art">

                    <defs>
                        <linearGradient id="boxGradient">
                            <stop stop-color="#818cf8"/>
                            <stop offset="1"
                                  stop-color="#4f46e5"/>
                        </linearGradient>
                    </defs>

                    <circle cx="130" cy="125" r="105"
                            fill="#6366f1" opacity=".12"/>

                    <rect x="38" y="120"
                          width="184" height="105"
                          rx="18" fill="url(#boxGradient)"/>

                    <path d="M38 132 L60 100 H200 L222 132"
                          fill="#a5b4fc"/>

                    <rect x="80" y="120"
                          width="100" height="9"
                          rx="4" fill="#312e81"/>

                    <g transform="rotate(-12 130 65)">

                        <rect x="88" y="12"
                              width="84" height="113"
                              rx="10" fill="white"/>

                        <circle cx="130" cy="51" r="24"
                                fill="#e0e7ff"/>

                        <path d="M116 51 L127 62 L144 41"
                              fill="none"
                              stroke="#4f46e5"
                              stroke-width="5"
                              stroke-linecap="round"
                              stroke-linejoin="round"/>

                        <rect x="104" y="86"
                              width="52" height="5"
                              rx="2" fill="#c7d2fe"/>

                        <rect x="104" y="98"
                              width="38" height="5"
                              rx="2" fill="#e0e7ff"/>

                    </g>

                    <path d="M110 172 L125 187 L153 156"
                          fill="none"
                          stroke="white"
                          stroke-width="8"
                          stroke-linecap="round"
                          stroke-linejoin="round"/>

                </svg>

                <h2>Every vote matters.</h2>
                <p>Leadership starts with you.</p>

            </div>

            <div class="float-label float-left">
                <span class="mini-icon">✓</span>
                Verified participation
            </div>

            <div class="float-label float-right">
                <span class="mini-icon">↗</span>
                Digital democracy
            </div>

        </div>

    </section>

    <section class="trust-strip">

        <div>
            <strong>100%</strong>
            <span>Digital experience</span>
        </div>

        <div>
            <strong>2 Roles</strong>
            <span>Admin and voter</span>
        </div>

        <div>
            <strong>1 Vote</strong>
            <span>Per eligible election</span>
        </div>

        <div>
            <strong>24/7</strong>
            <span>Access when hosted</span>
        </div>

    </section>

    <section class="landing-section" id="features">

        <div class="section-heading">
            <span class="eyebrow">PLATFORM FEATURES</span>
            <h2>Democracy made simple.</h2>

            <p>
                Everything your campus needs to conduct
                organized digital elections.
            </p>
        </div>

        <div class="feature-grid">

            <article class="feature-card">
                <div class="feature-icon">✓</div>
                <h3>Verified participation</h3>
                <p>
                    Only approved and eligible voters can
                    participate in an election.
                </p>
            </article>

            <article class="feature-card">
                <div class="feature-icon violet">◎</div>
                <h3>Private ballot design</h3>
                <p>
                    Ballot choices are stored separately
                    from direct voter identifiers.
                </p>
            </article>

            <article class="feature-card">
                <div class="feature-icon green">↗</div>
                <h3>Clear results</h3>
                <p>
                    Explore published election results,
                    vote distributions and winners.
                </p>
            </article>

            <article class="feature-card">
                <div class="feature-icon amber">◷</div>
                <h3>Scheduled elections</h3>
                <p>
                    Elections automatically open and close
                    based on configured schedules.
                </p>
            </article>

            <article class="feature-card">
                <div class="feature-icon">▦</div>
                <h3>Multiple elections</h3>
                <p>
                    Manage class representative, council,
                    faculty and club elections.
                </p>
            </article>

            <article class="feature-card">
                <div class="feature-icon violet">♙</div>
                <h3>Role-based access</h3>
                <p>
                    Dedicated workspaces for administrators,
                    students and faculty members.
                </p>
            </article>

        </div>

    </section>

    <section class="landing-section soft-section"
             id="how-it-works">

        <div class="section-heading">

            <span class="eyebrow">GET STARTED</span>

            <h2>Three simple steps.</h2>

        </div>

        <div class="feature-grid three-columns">

            <article class="feature-card">
                <span class="step-number">01</span>
                <h3>Create an account</h3>
                <p>
                    Register with your campus details
                    and await admin approval.
                </p>
            </article>

            <article class="feature-card">
                <span class="step-number">02</span>
                <h3>Explore elections</h3>
                <p>
                    Discover eligible elections and
                    read candidate manifestos.
                </p>
            </article>

            <article class="feature-card">
                <span class="step-number">03</span>
                <h3>Make your choice</h3>
                <p>
                    Cast your vote and discover the
                    results after publication.
                </p>
            </article>

        </div>

    </section>

    <section class="cta-section" id="about">

        <span class="eyebrow">YOUR VOICE MATTERS</span>

        <h2>Shape the future of your campus.</h2>

        <p>
            Participate in a better digital election experience.
        </p>

        <a href="app?view=register" class="btn btn-large">
            Join Election Hub →
        </a>

    </section>

</main>

<footer class="footer">

    <a href="./" class="brand">
        Election<span>Hub.</span>
    </a>

    <p>Campus Election Management System</p>

    <small>
        &copy; 2026 Election Hub.
        Java Course Project.
    </small>

</footer>

</body>
</html>
