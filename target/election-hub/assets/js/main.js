
document.addEventListener("DOMContentLoaded", () => {

    // ==================================
    // 1. DISPLAY CURRENT DATE
    // ==================================

    const dateElement =
        document.querySelector(".today-date");

    if (dateElement) {

        dateElement.textContent =
            new Intl.DateTimeFormat("en-IN", {
                weekday: "short",
                day: "numeric",
                month: "short",
                year: "numeric",
                timeZone: "Asia/Kolkata"
            }).format(new Date());

    }


    // ==================================
    // 2. SHOW / HIDE PASSWORD
    // ==================================

    document.querySelectorAll(".password-toggle")
        .forEach(button => {

            button.addEventListener("click", () => {

                const input = button.parentElement
                    .querySelector("input");

                const hidden = input.type === "password";

                input.type = hidden
                    ? "text"
                    : "password";

                button.textContent = hidden
                    ? "Hide"
                    : "Show";

            });

        });


    // ==================================
    // 3. STUDENT / FACULTY REGISTRATION
    // ==================================

    const voterType = document.getElementById("type");

    const semester = document.getElementById("semester");

    const semesterField =
        document.getElementById("semester-field");

    if (voterType && semester && semesterField) {

        function updateSemester() {

            const faculty =
                voterType.value === "FACULTY";

            semester.disabled = faculty;

            semester.required = !faculty;

            semesterField.hidden = faculty;

            if (faculty) {
                semester.value = "";
            }

        }

        voterType.addEventListener(
            "change",
            updateSemester
        );

        updateSemester();

    }


    // ==================================
    // 4. ELECTION ELIGIBILITY FORM
    // ==================================

    const eligibleType =
        document.getElementById("eligible-type");

    const eligibleSemester =
        document.getElementById("eligible-semester");

    if (eligibleType && eligibleSemester) {

        function updateEligibility() {

            const faculty =
                eligibleType.value === "FACULTY";

            eligibleSemester.disabled = faculty;

            if (faculty) {
                eligibleSemester.value = "";
            }

        }

        eligibleType.addEventListener(
            "change",
            updateEligibility
        );

        updateEligibility();

    }


    // ==================================
    // 5. ELECTION TIME VALIDATION
    // ==================================

    const electionForm =
        document.getElementById("create-election-form");

    if (electionForm) {

        const start = electionForm.querySelector(
            '[name="startTime"]'
        );

        const end = electionForm.querySelector(
            '[name="endTime"]'
        );

        function currentIST() {

            const parts = new Intl.DateTimeFormat(
                "en-GB",
                {
                    timeZone: "Asia/Kolkata",
                    year: "numeric",
                    month: "2-digit",
                    day: "2-digit",
                    hour: "2-digit",
                    minute: "2-digit",
                    hourCycle: "h23"
                }
            ).formatToParts(new Date());

            const values = {};

            parts.forEach(part => {
                values[part.type] = part.value;
            });

            return `${values.year}-${values.month}-${values.day}T${values.hour}:${values.minute}`;

        }

        start.min = currentIST();

        start.addEventListener("change", () => {

            end.min = start.value;

            if (end.value && end.value <= start.value) {
                end.value = "";
            }

            end.setCustomValidity("");

        });

        end.addEventListener("input", () => {
            end.setCustomValidity("");
        });

        electionForm.addEventListener("submit", event => {

            if (end.value <= start.value) {

                event.preventDefault();

                end.setCustomValidity(
                    "End time must be after start time."
                );

                end.reportValidity();

            }

        });

    }


    // ==================================
    // 6. ELECTION COUNTDOWN TIMER
    // ==================================

    function updateCountdowns() {

        document.querySelectorAll(".countdown")
            .forEach(timer => {

                const endTime =
                    Number(timer.dataset.end);

                const remaining =
                    endTime - Date.now();

                if (remaining <= 0) {

                    timer.textContent =
                        "Voting closed — refresh page";

                    const card =
                        timer.closest(".election-card");

                    if (card) {

                        card.querySelectorAll(
                            ".vote-form button"
                        ).forEach(button => {

                            button.disabled = true;

                            button.textContent =
                                "Voting closed";

                        });

                    }

                    return;

                }

                const days = Math.floor(
                    remaining / 86400000
                );

                const hours = Math.floor(
                    remaining / 3600000
                ) % 24;

                const minutes = Math.floor(
                    remaining / 60000
                ) % 60;

                const seconds = Math.floor(
                    remaining / 1000
                ) % 60;

                timer.textContent =
                    "◷ Ends in " +
                    (days > 0 ? days + "d " : "") +
                    hours + "h " +
                    minutes + "m " +
                    seconds + "s";

            });

    }

    updateCountdowns();

    setInterval(updateCountdowns, 1000);


    // ==================================
    // 7. ELECTION STATUS FILTERS
    // ==================================

    const filterButtons =
        document.querySelectorAll(".filter-btn");

    const electionCards =
        document.querySelectorAll(".election-card");

    const filterEmpty =
        document.getElementById("filter-empty");

    filterButtons.forEach(button => {

        button.addEventListener("click", () => {

            filterButtons.forEach(btn => {

                btn.classList.remove(
                    "selected-filter"
                );

            });

            button.classList.add("selected-filter");

            const filter = button.dataset.filter;

            let visibleCount = 0;

            electionCards.forEach(card => {

                const visible =
                    filter === "ALL" ||
                    card.dataset.status === filter;

                card.hidden = !visible;

                if (visible) {
                    visibleCount++;
                }

            });

            if (filterEmpty) {

                filterEmpty.hidden =
                    visibleCount > 0 ||
                    electionCards.length === 0;

            }

        });

    });


    // ==================================
    // 8. MOBILE SIDEBAR
    // ==================================

    const sidebar =
        document.getElementById("sidebar");

    const menuToggle =
        document.getElementById("menu-toggle");

    if (sidebar && menuToggle) {

        menuToggle.addEventListener("click", () => {

            sidebar.classList.toggle("open");

            menuToggle.setAttribute(
                "aria-expanded",
                sidebar.classList.contains("open")
            );

        });

        document.addEventListener("click", event => {

            if (
                sidebar.classList.contains("open") &&
                !sidebar.contains(event.target) &&
                !menuToggle.contains(event.target)
            ) {

                sidebar.classList.remove("open");

                menuToggle.setAttribute(
                    "aria-expanded", "false"
                );

            }

        });

    }


    // ==================================
    // 9. SIDEBAR ACTIVE NAVIGATION
    // ==================================

    const navItems =
        document.querySelectorAll(".nav-item");

    navItems.forEach(item => {

        item.addEventListener("click", () => {

            navItems.forEach(link => {

                link.classList.remove("active-nav");

            });

            item.classList.add("active-nav");

            if (sidebar) {
                sidebar.classList.remove("open");
            }

            if (menuToggle) {
                menuToggle.setAttribute(
                    "aria-expanded", "false"
                );
            }

        });

    });


    // ==================================
    // 10. CUSTOM VOTE CONFIRMATION MODAL
    // ==================================

    const modal =
        document.getElementById("vote-modal");

    const confirmButton =
        document.getElementById("submit-vote");

    const cancelButton =
        document.getElementById("cancel-vote");

    const candidateName =
        document.getElementById(
            "selected-candidate-name"
        );

    let pendingForm = null;

    document.querySelectorAll(".vote-form")
        .forEach(form => {

            form.addEventListener("submit", event => {

                if (form.dataset.confirmed === "true") {
                    return;
                }

                event.preventDefault();

                const selected = form.querySelector(
                    'input[name="candidateId"]:checked'
                );

                if (!selected) {

                    form.reportValidity();

                    return;

                }

                const label = selected.closest(
                    ".candidate-option"
                );

                const name = label.querySelector(
                    "strong"
                ).textContent.trim();

                pendingForm = form;

                if (modal && typeof modal.showModal === "function") {

                    candidateName.textContent = name;

                    modal.showModal();

                } else {

                    const confirmed = window.confirm(
                        "Submit vote for " + name + "?"
                    );

                    if (confirmed) {

                        form.dataset.confirmed = "true";

                        form.requestSubmit();

                    }

                }

            });

        });

    if (modal && cancelButton && confirmButton) {

        cancelButton.addEventListener("click", () => {

            pendingForm = null;

            modal.close();

        });

        confirmButton.addEventListener("click", () => {

            if (!pendingForm) return;

            const form = pendingForm;

            pendingForm = null;

            modal.close();

            form.dataset.confirmed = "true";

            form.requestSubmit();

            const button = form.querySelector(
                'button:not([type="button"])'
            );

            if (button) {

                button.disabled = true;

                button.textContent = "Submitting vote...";

            }

        });

        modal.addEventListener("cancel", () => {

            pendingForm = null;

        });

    }


    // ==================================
    // 11. TOAST NOTIFICATIONS
    // ==================================

    const toast =
        document.querySelector(".toast");

    if (toast) {

        const closeButton =
            toast.querySelector(".toast-close");

        if (closeButton) {

            closeButton.addEventListener("click", () => {

                toast.remove();

            });

        }

    }


    // ==================================
    // 12. ANIMATED STATISTICS
    // ==================================

    const reducedMotion = window.matchMedia(
        "(prefers-reduced-motion: reduce)"
    ).matches;

    if (!reducedMotion) {

        document.querySelectorAll(".stat-number")
            .forEach(element => {

                const target = Number(
                    element.textContent.trim()
                );

                if (!Number.isFinite(target) || target <= 0) {
                    return;
                }

                const duration = 650;

                const startTime = performance.now();

                function animate(now) {

                    const progress = Math.min(
                        (now - startTime) / duration,
                        1
                    );

                    element.textContent = Math.floor(
                        progress * target
                    );

                    if (progress < 1) {

                        requestAnimationFrame(animate);

                    }

                }

                requestAnimationFrame(animate);

            });

    }

});
