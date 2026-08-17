<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>

<html>

<head>

<meta charset="UTF-8">

<meta name="viewport"
      content="width=device-width, initial-scale=1.0">

<title>Employee Topic Tracker</title>


<style>

/* =========================================================
   GLOBAL RESET
========================================================= */

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}


html {
    scroll-behavior: smooth;
}


body {

    font-family:
        "Segoe UI",
        Arial,
        sans-serif;

    min-height: 100vh;

    color: #ffffff;

    background:
        radial-gradient(
            circle at 20% 20%,
            rgba(120, 70, 255, 0.20),
            transparent 35%
        ),
        radial-gradient(
            circle at 80% 80%,
            rgba(0, 220, 255, 0.15),
            transparent 35%
        ),
        #050510;

    overflow-x: hidden;

    cursor: none;
}


/* =========================================================
   CUSTOM MAGICAL CURSOR
========================================================= */

.magic-cursor {

    position: fixed;

    width: 22px;
    height: 22px;

    pointer-events: none;

    z-index: 99999;

    transform:
        translate(-50%, -50%)
        rotate(-25deg);

}


.magic-cursor::before {

    content: "✦";

    position: absolute;

    font-size: 24px;

    color: #ffffff;

    text-shadow:
        0 0 5px #fff,
        0 0 10px #9b5cff,
        0 0 20px #5ce1ff,
        0 0 35px #9b5cff;

    animation:
        magicPulse 1s infinite alternate;
}


@keyframes magicPulse {

    from {
        transform: scale(0.8);
    }

    to {
        transform: scale(1.3);
    }
}


/* =========================================================
   MAGIC TRAIL
========================================================= */

.spark {

    position: fixed;

    width: 5px;
    height: 5px;

    border-radius: 50%;

    pointer-events: none;

    z-index: 99998;

    background: #ffffff;

    box-shadow:
        0 0 6px #ffffff,
        0 0 12px #9b5cff,
        0 0 20px #5ce1ff;

    animation:
        sparkleFade 0.8s linear forwards;
}


@keyframes sparkleFade {

    0% {

        opacity: 1;

        transform:
            scale(1)
            translateY(0);
    }

    100% {

        opacity: 0;

        transform:
            scale(0)
            translateY(-25px);
    }
}


/* =========================================================
   BACKGROUND PARTICLES
========================================================= */

.particle {

    position: fixed;

    width: 3px;
    height: 3px;

    border-radius: 50%;

    background: #ffffff;

    opacity: 0.5;

    pointer-events: none;

    animation:
        floatParticle linear infinite;
}


@keyframes floatParticle {

    from {

        transform:
            translateY(100vh);

        opacity: 0;
    }

    20% {
        opacity: 0.6;
    }

    80% {
        opacity: 0.6;
    }

    to {

        transform:
            translateY(-10vh);

        opacity: 0;
    }
}


/* =========================================================
   MAIN WRAPPER
========================================================= */

.page-wrapper {

    width: 100%;

    min-height: 100vh;

    padding:
        50px 20px 70px;
}


/* =========================================================
   MAIN CARD
========================================================= */

.form-card {

    position: relative;

    width: 850px;

    max-width: 100%;

    margin: auto;

    padding: 45px;

    border-radius: 28px;

    background:
        rgba(15, 15, 30, 0.82);

    border:
        1px solid rgba(255,255,255,0.12);

    backdrop-filter:
        blur(25px);

    -webkit-backdrop-filter:
        blur(25px);

    box-shadow:

        0 30px 80px
        rgba(0,0,0,0.55),

        inset 0 0 30px
        rgba(255,255,255,0.025);

    overflow: hidden;
}


/* Animated border */

.form-card::before {

    content: "";

    position: absolute;

    inset: -2px;

    border-radius: 30px;

    background:
        linear-gradient(
            120deg,
            transparent,
            rgba(155,92,255,0.8),
            transparent,
            rgba(92,225,255,0.7),
            transparent
        );

    background-size: 300% 300%;

    animation:
        borderAnimation 8s linear infinite;

    z-index: -1;
}


@keyframes borderAnimation {

    0% {
        background-position: 0% 50%;
    }

    50% {
        background-position: 100% 50%;
    }

    100% {
        background-position: 0% 50%;
    }
}


/* =========================================================
   HEADER
========================================================= */

.header {

    text-align: center;

    margin-bottom: 40px;
}


.logo {

    width: 70px;
    height: 70px;

    margin:
        0 auto 20px;

    display: flex;

    align-items: center;

    justify-content: center;

    border-radius: 22px;

    font-size: 32px;

    background:
        linear-gradient(
            135deg,
            #8f4cff,
            #00d9ff
        );

    box-shadow:
        0 0 35px
        rgba(140,80,255,0.5);
}


.header h1 {

    font-size: 34px;

    font-weight: 700;

    letter-spacing: -1px;

    background:
        linear-gradient(
            90deg,
            #ffffff,
            #a78bfa,
            #67e8f9
        );

    -webkit-background-clip: text;

    -webkit-text-fill-color: transparent;
}


.header p {

    margin-top: 10px;

    color: #9ca3af;

    font-size: 15px;
}


/* =========================================================
   PROGRESS BAR
========================================================= */

.progress-area {

    margin-bottom: 40px;
}


.progress-info {

    display: flex;

    justify-content: space-between;

    margin-bottom: 10px;

    font-size: 13px;

    color: #9ca3af;
}


.progress-bar {

    height: 7px;

    width: 100%;

    border-radius: 20px;

    background: #1b1b2d;

    overflow: hidden;
}


.progress-fill {

    width: 0%;

    height: 100%;

    border-radius: 20px;

    background:
        linear-gradient(
            90deg,
            #8b5cf6,
            #06b6d4
        );

    box-shadow:
        0 0 15px
        rgba(6,182,212,0.6);

    transition:
        width 0.4s ease;
}


/* =========================================================
   SECTION
========================================================= */

.section {

    margin-top: 35px;
}


.section-heading {

    display: flex;

    align-items: center;

    gap: 12px;

    margin-bottom: 22px;
}


.section-number {

    width: 35px;
    height: 35px;

    display: flex;

    align-items: center;

    justify-content: center;

    border-radius: 10px;

    font-weight: bold;

    background:
        linear-gradient(
            135deg,
            #7c3aed,
            #06b6d4
        );
}


.section-heading h2 {

    font-size: 18px;

    color: #e5e7eb;
}


/* =========================================================
   FORM GRID
========================================================= */

.form-grid {

    display: grid;

    grid-template-columns:
        repeat(2, 1fr);

    gap: 22px;
}


.form-group {

    margin-bottom: 5px;
}


.full-width {

    grid-column:
        1 / -1;
}


.form-label {

    display: block;

    margin-bottom: 9px;

    color: #cbd5e1;

    font-size: 14px;

    font-weight: 600;
}


/* =========================================================
   TEXT INPUT
========================================================= */

.text-input {

    width: 100%;

    padding: 14px 16px;

    color: #ffffff;

    background:
        rgba(255,255,255,0.045);

    border:
        1px solid
        rgba(255,255,255,0.12);

    border-radius: 12px;

    outline: none;

    font-size: 14px;

    transition:
        0.3s ease;
}


.text-input::placeholder {

    color: #6b7280;
}


.text-input:focus {

    border-color: #8b5cf6;

    background:
        rgba(139,92,246,0.08);

    box-shadow:
        0 0 0 3px
        rgba(139,92,246,0.12),

        0 0 20px
        rgba(139,92,246,0.15);

    transform:
        translateY(-1px);
}


/* =========================================================
   RADIO CARDS
========================================================= */

.radio-group {

    display: flex;

    gap: 12px;

    flex-wrap: wrap;
}


.radio-option {

    position: relative;

    flex: 1;

    min-width: 120px;
}


.radio-option input {

    position: absolute;

    opacity: 0;
}


.radio-option label {

    display: flex;

    justify-content: center;

    align-items: center;

    padding: 13px 15px;

    border-radius: 12px;

    border:
        1px solid
        rgba(255,255,255,0.10);

    background:
        rgba(255,255,255,0.035);

    color: #9ca3af;

    font-size: 14px;

    font-weight: 600;

    transition:
        0.3s ease;

    cursor: none;
}


.radio-option label:hover {

    border-color:
        rgba(139,92,246,0.5);

    color: #ffffff;

    transform:
        translateY(-2px);
}


.radio-option input:checked + label {

    color: #ffffff;

    border-color: #8b5cf6;

    background:
        linear-gradient(
            135deg,
            rgba(139,92,246,0.25),
            rgba(6,182,212,0.12)
        );

    box-shadow:
        0 0 20px
        rgba(139,92,246,0.15);
}


/* =========================================================
   TEXTAREA
========================================================= */

textarea {

    width: 100%;

    min-height: 120px;

    resize: vertical;

    padding: 15px;

    color: #ffffff;

    background:
        rgba(255,255,255,0.045);

    border:
        1px solid
        rgba(255,255,255,0.12);

    border-radius: 12px;

    outline: none;

    font-family: inherit;

    font-size: 14px;

    transition:
        0.3s ease;
}


textarea::placeholder {

    color: #6b7280;
}


textarea:focus {

    border-color: #06b6d4;

    box-shadow:
        0 0 0 3px
        rgba(6,182,212,0.10);
}


/* =========================================================
   SUBMIT BUTTON
========================================================= */

.submit-area {

    margin-top: 45px;
}


.submit-btn {

    position: relative;

    width: 100%;

    padding: 17px;

    border: none;

    border-radius: 14px;

    color: white;

    font-size: 16px;

    font-weight: 700;

    letter-spacing: 0.3px;

    background:
        linear-gradient(
            100deg,
            #7c3aed,
            #06b6d4,
            #7c3aed
        );

    background-size:
        200% auto;

    box-shadow:
        0 10px 30px
        rgba(124,58,237,0.25);

    cursor: none;

    transition:
        0.4s ease;
}


.submit-btn:hover {

    background-position:
        right center;

    transform:
        translateY(-3px);

    box-shadow:
        0 15px 40px
        rgba(124,58,237,0.4);
}


.submit-btn:active {

    transform:
        translateY(0);
}


/* =========================================================
   FOOTER
========================================================= */

.footer {

    text-align: center;

    margin-top: 25px;

    color: #6b7280;

    font-size: 12px;
}


/* =========================================================
   RESPONSIVE
========================================================= */

@media(max-width: 700px) {

    .form-card {

        padding: 25px;

        border-radius: 20px;
    }


    .form-grid {

        grid-template-columns: 1fr;
    }


    .full-width {

        grid-column: auto;
    }


    .header h1 {

        font-size: 27px;
    }
}


</style>

</head>


<body>


<!-- =====================================================
     MAGIC CURSOR
===================================================== -->

<div class="magic-cursor"></div>


<!-- =====================================================
     MAIN PAGE
===================================================== -->

<div class="page-wrapper">


<div class="form-card">


    <!-- HEADER -->

    <div class="header">

        <div class="logo">
            ✦
        </div>

        <h1>
            Employee Topic Tracker
        </h1>

        <p>
            Daily Training & Topic Verification System
        </p>

    </div>



    <!-- PROGRESS -->

    <div class="progress-area">

        <div class="progress-info">

            <span>
                Form Progress
            </span>

            <span id="progressText">
                0%
            </span>

        </div>

        <div class="progress-bar">

            <div
                class="progress-fill"
                id="progressFill">
            </div>

        </div>

    </div>



    <!-- =================================================
         FORM
    ================================================== -->

    <form
        action="TopicTrackingServlet"
        method="post"
        id="trackingForm">


        <!-- =================================================
             EMPLOYEE DETAILS
        ================================================== -->

        <div class="section">


            <div class="section-heading">

                <div class="section-number">
                    01
                </div>

                <h2>
                    Employee Details
                </h2>

            </div>


            <div class="form-grid">


                <!-- EMP ID -->

                <div class="form-group">

                    <label class="form-label">
                        Employee ID
                    </label>

                    <input
                        type="text"
                        name="empId"
                        class="text-input"
                        placeholder="Enter employee ID"
                        required>

                </div>


                <!-- NAME -->

                <div class="form-group">

                    <label class="form-label">
                        Employee Name
                    </label>

                    <input
                        type="text"
                        name="name"
                        class="text-input"
                        placeholder="Enter full name"
                        required>

                </div>


                <!-- EMAIL -->

                <div
                    class="form-group full-width">

                    <label class="form-label">
                        Email Address
                    </label>

                    <input
                        type="email"
                        name="email"
                        class="text-input"
                        placeholder="Enter email address"
                        required>

                </div>


            </div>

        </div>



        <!-- =================================================
             TOPIC DETAILS
        ================================================== -->

        <div class="section">


            <div class="section-heading">

                <div class="section-number">
                    02
                </div>

                <h2>
                    Topic & Attendance
                </h2>

            </div>



            <div class="form-grid">


                <!-- TOPIC READINESS -->

                <div class="form-group">

                    <label class="form-label">
                        Topic Readiness
                    </label>

                    <div class="radio-group">

                        <div class="radio-option">

                            <input
                                type="radio"
                                id="topicYes"
                                name="topicReadiness"
                                value="Yes"
                                required>

                            <label for="topicYes">
                                ✓ Yes
                            </label>

                        </div>


                        <div class="radio-option">

                            <input
                                type="radio"
                                id="topicNo"
                                name="topicReadiness"
                                value="No">

                            <label for="topicNo">
                                ✕ No
                            </label>

                        </div>

                    </div>

                </div>



                <!-- REACHING STATUS -->

                <div class="form-group">

                    <label class="form-label">
                        Reaching Status
                    </label>

                    <div class="radio-group">

                        <div class="radio-option">

                            <input
                                type="radio"
                                id="reachYes"
                                name="reachingStatus"
                                value="Yes"
                                required>

                            <label for="reachYes">
                                ✓ Yes
                            </label>

                        </div>


                        <div class="radio-option">

                            <input
                                type="radio"
                                id="reachNo"
                                name="reachingStatus"
                                value="No">

                            <label for="reachNo">
                                ✕ No
                            </label>

                        </div>

                    </div>

                </div>



                <!-- ATTENDANCE -->

                <div class="form-group">

                    <label class="form-label">
                        Attendance
                    </label>

                    <div class="radio-group">

                        <div class="radio-option">

                            <input
                                type="radio"
                                id="attendanceTaken"
                                name="attendance"
                                value="Taken"
                                required>

                            <label for="attendanceTaken">
                                ✓ Taken
                            </label>

                        </div>


                        <div class="radio-option">

                            <input
                                type="radio"
                                id="attendanceNotTaken"
                                name="attendance"
                                value="Not Taken">

                            <label for="attendanceNotTaken">
                                ✕ Not Taken
                            </label>

                        </div>

                    </div>

                </div>



                <!-- ID VERIFICATION -->

                <div class="form-group">

                    <label class="form-label">
                        ID Collection / Verification
                    </label>

                    <div class="radio-group">

                        <div class="radio-option">

                            <input
                                type="radio"
                                id="verified"
                                name="idVerification"
                                value="Verified"
                                required>

                            <label for="verified">
                                ✓ Verified
                            </label>

                        </div>


                        <div class="radio-option">

                            <input
                                type="radio"
                                id="notVerified"
                                name="idVerification"
                                value="Not Verified">

                            <label for="notVerified">
                                ✕ Not Verified
                            </label>

                        </div>

                    </div>

                </div>



                <!-- FEEDBACK -->

                <div
                    class="form-group full-width">

                    <label class="form-label">

                        Feedback

                        <span
                            style="
                            color:#6b7280;
                            font-weight:400;">
                            (Optional)
                        </span>

                    </label>

                    <textarea
                        name="feedback"
                        placeholder="Share your feedback..."></textarea>

                </div>


            </div>

        </div>



        <!-- =================================================
             VERIFICATION
        ================================================== -->

        <div class="section">


            <div class="section-heading">

                <div class="section-number">
                    03
                </div>

                <h2>
                    Verification & Tracking
                </h2>

            </div>



            <div class="form-grid">


                <!-- HANDS ON -->

                <div class="form-group">

                    <label class="form-label">
                        Hands-on Verification
                    </label>

                    <div class="radio-group">

                        <div class="radio-option">

                            <input
                                type="radio"
                                id="handsYes"
                                name="handsOnVerification"
                                value="Yes"
                                required>

                            <label for="handsYes">
                                ✓ Verified
                            </label>

                        </div>


                        <div class="radio-option">

                            <input
                                type="radio"
                                id="handsNo"
                                name="handsOnVerification"
                                value="No">

                            <label for="handsNo">
                                ✕ Not Verified
                            </label>

                        </div>

                    </div>

                </div>



                <!-- MORNING -->

                <div class="form-group">

                    <label class="form-label">
                        Topic Tracker — Morning
                    </label>

                    <div class="radio-group">

                        <div class="radio-option">

                            <input
                                type="radio"
                                id="morningUpdated"
                                name="topicTrackerMorning"
                                value="Updated"
                                required>

                            <label for="morningUpdated">
                                ✓ Updated
                            </label>

                        </div>


                        <div class="radio-option">

                            <input
                                type="radio"
                                id="morningNotUpdated"
                                name="topicTrackerMorning"
                                value="Not Updated">

                            <label for="morningNotUpdated">
                                ✕ Not Updated
                            </label>

                        </div>

                    </div>

                </div>



                <!-- AFTERNOON -->

                <div class="form-group">

                    <label class="form-label">
                        Topic Tracker — Afternoon
                    </label>

                    <div class="radio-group">

                        <div class="radio-option">

                            <input
                                type="radio"
                                id="afternoonUpdated"
                                name="topicTrackerAfternoon"
                                value="Updated"
                                required>

                            <label for="afternoonUpdated">
                                ✓ Updated
                            </label>

                        </div>


                        <div class="radio-option">

                            <input
                                type="radio"
                                id="afternoonNotUpdated"
                                name="topicTrackerAfternoon"
                                value="Not Updated">

                            <label for="afternoonNotUpdated">
                                ✕ Not Updated
                            </label>

                        </div>

                    </div>

                </div>



                <!-- ACKNOWLEDGEMENT -->

                <div class="form-group">

                    <label class="form-label">
                        Next Day Topic Acknowledgement
                    </label>

                    <div class="radio-group">

                        <div class="radio-option">

                            <input
                                type="radio"
                                id="ackYes"
                                name="nextDayAcknowledgement"
                                value="Yes"
                                required>

                            <label for="ackYes">
                                ✓ Yes
                            </label>

                        </div>


                        <div class="radio-option">

                            <input
                                type="radio"
                                id="ackNo"
                                name="nextDayAcknowledgement"
                                value="No">

                            <label for="ackNo">
                                ✕ No
                            </label>

                        </div>

                    </div>

                </div>



                <!-- NEXT DAY READINESS -->

                <div
                    class="form-group full-width">

                    <label class="form-label">
                        Next Day Topic Readiness
                    </label>

                    <div class="radio-group">

                        <div class="radio-option">

                            <input
                                type="radio"
                                id="nextYes"
                                name="nextDayReadiness"
                                value="Yes"
                                required>

                            <label for="nextYes">
                                ✓ Ready
                            </label>

                        </div>


                        <div class="radio-option">

                            <input
                                type="radio"
                                id="nextNo"
                                name="nextDayReadiness"
                                value="No">

                            <label for="nextNo">
                                ✕ Not Ready
                            </label>

                        </div>

                    </div>

                </div>


            </div>

        </div>



        <!-- =================================================
             SUBMIT
        ================================================== -->

        <div class="submit-area">

            <button
                type="submit"
                class="submit-btn"
                id="submitBtn">

                ✨ Submit Tracking Details

            </button>

        </div>


    </form>



    <div class="footer">

        Employee Topic Tracking System
        •
        Secure Record Submission

    </div>


</div>

</div>



<script>

/* =========================================================
   MAGICAL CURSOR
========================================================= */

const cursor =
    document.querySelector(".magic-cursor");


document.addEventListener(
    "mousemove",
    function(event) {

        cursor.style.left =
            event.clientX + "px";

        cursor.style.top =
            event.clientY + "px";


        createSpark(
            event.clientX,
            event.clientY
        );

    }
);


/* =========================================================
   SPARKLE CREATION
========================================================= */

function createSpark(x, y) {

    const spark =
        document.createElement("div");

    spark.className =
        "spark";


    spark.style.left =
        x + "px";

    spark.style.top =
        y + "px";


    document.body.appendChild(
        spark
    );


    setTimeout(
        () => spark.remove(),
        800
    );
}


/* =========================================================
   BACKGROUND PARTICLES
========================================================= */

function createParticles() {

    for(let i = 0; i < 35; i++) {

        const particle =
            document.createElement("div");

        particle.className =
            "particle";


        particle.style.left =
            Math.random() * 100 + "vw";


        particle.style.animationDuration =
            (5 + Math.random() * 10) + "s";


        particle.style.animationDelay =
            Math.random() * 8 + "s";


        document.body.appendChild(
            particle
        );
    }
}


createParticles();


/* =========================================================
   FORM PROGRESS
========================================================= */

const form =
    document.getElementById(
        "trackingForm"
    );


const progressFill =
    document.getElementById(
        "progressFill"
    );


const progressText =
    document.getElementById(
        "progressText"
    );


function updateProgress() {

    const requiredFields =
        form.querySelectorAll(
            "[required]"
        );


    let completed = 0;


    const radioGroups =
        new Set();


    requiredFields.forEach(
        field => {

            if(field.type === "radio") {

                radioGroups.add(
                    field.name
                );

            }
            else if(field.value.trim() !== "") {

                completed++;

            }

        }
    );


    radioGroups.forEach(
        groupName => {

            const checked =
                form.querySelector(
                    `input[name="${groupName}"]:checked`
                );


            if(checked) {

                completed++;

            }

        }
    );


    const total =
        form.querySelectorAll(
            "input[required]:not([type='radio'])"
        ).length
        + radioGroups.size;


    let percentage =
        Math.round(
            (completed / total) * 100
        );


    if(percentage > 100) {

        percentage = 100;

    }


    progressFill.style.width =
        percentage + "%";


    progressText.textContent =
        percentage + "%";
}


form.addEventListener(
    "input",
    updateProgress
);


form.addEventListener(
    "change",
    updateProgress
);


/* =========================================================
   SUBMIT ANIMATION
========================================================= */

form.addEventListener(
    "submit",
    function() {

        const button =
            document.getElementById(
                "submitBtn"
            );


        button.innerHTML =
            "⏳ Saving Your Details...";


        button.style.pointerEvents =
            "none";

    }
);


/* =========================================================
   INITIAL PROGRESS
========================================================= */

updateProgress();


/* =========================================================
   BUTTON MAGIC EFFECT
========================================================= */

document
    .querySelectorAll(
        "button, label"
    )
    .forEach(
        element => {

            element.addEventListener(
                "mouseenter",
                function() {

                    cursor.style.transform =
                        "translate(-50%, -50%) scale(1.5)";

                }
            );


            element.addEventListener(
                "mouseleave",
                function() {

                    cursor.style.transform =
                        "translate(-50%, -50%) scale(1)";

                }
            );

        }
    );

</script>


</body>

</html>