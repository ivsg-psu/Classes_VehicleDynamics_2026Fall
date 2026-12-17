# Homework 06

Meeting assets for ME 452 Meetings are ready!

Meeting summary

## Overview

This session was a live, interactive office-hours-style class meeting focused on resolving technical issues with homework and quiz submissions, clarifying how the course's MATLAB-based grading system works, and discussing vehicle dynamics concepts related to the bicycle model. Sean guided students through the submission workflow, debugged live code errors, and addressed conceptual questions about state space representations.

### Key Concepts or Theories

- MATLAB Grading System: A custom menu-driven tool that manages homework and quiz submissions, saves student parameters locally in a data folder, and generates graded codes for Canvas submission.
- Vehicle Parameters File: A persistent .mat file (vehicleparameters.mat) generated from Homework 4 that stores individual vehicle data and is reused across all subsequent assignments.
- Bicycle Model State Space: The dynamic bicycle model is a second-order (two-state) system using lateral velocity and yaw rate as states. Extended versions (error-state, kinematic, or longitudinal-inclusive models) yield three-, four-, five-, or six-state representations depending on context.
- P-Code (MATLAB): A method of compiling MATLAB scripts into a human-unreadable but executable format, used to protect intellectual property while sharing functional code.
- GitHub Workflow: Students sync course files via GitHub; Sean pushes bug fixes and updates that students pull to keep their local repositories current.

### Important Questions Raised

- How does the MATLAB grading tool handle conflicting student ID entries saved in multiple files?
- How many states does the dynamic bicycle model have, and why does ChatGPT give an incorrect answer of four states?
- How should students handle vehicle-specific edge cases (e.g., rotary engines, mismatched front/rear tire sizes) when entering parameters?
- Where can students find recordings of past Friday lectures?

## Key Takeaways and Summary of Learning Objectives

- The exam originally scheduled for the following Wednesday will be delayed by one week due to student conflicts with a Heat Transfer exam, as confirmed by a class poll.
- Quizzes up to Quiz 16 and Homeworks up to Homework 6 are currently available; Sean is actively fixing bugs before pushing further assignments.
- The vehicleparameters.mat file created in Homework 4 is essential for all subsequent homeworks and quizzes; students must ensure it exists in the correct data folder before running later scripts.
- The dynamic bicycle model studied in class is a two-state system (lateral velocity and yaw rate); higher-order variants exist for specific applications such as path tracking or ABS but are not the focus of this course.
- Homework 5 (Automated Parking) requires students to enter their unique goal position coordinates from the problem statement into the simulation script; failure to do so results in incorrect answers.
- Homework 6 (Dynamic Bicycle Model Simulation) is nearly identical in structure to Homework 3 (Kinematic Bicycle Model Simulation); students should reference Homework 3 as a guide.
- Students should always run MATLAB scripts from the root repository folder (e.g., 2026 fall) and avoid double-clicking into subfolders, as MATLAB automatically changes the working directory, causing file path errors.
- Quiz 15 had a bug where certain valid answers (e.g., the value 5) were not accepted; this was fixed and students should pull the update from GitHub.
- Quiz 16 had a bug related to an unrecognized variable fignum; a workaround is to manually assign fignum = 1 in the MATLAB command window before running the script. A permanent fix is in progress.

## Topic 1: MATLAB Homework and Quiz Submission Workflow

The course uses a custom MATLAB-based grading system rather than relying solely on Canvas. Each assignment is launched via a menu-driven script that prompts students for their seven-digit Penn State student ID, loads their vehicle parameters, runs the simulation or quiz, and generates a unique graded code. Students copy this code into Canvas and then submit the assignment.

A key source of confusion was the distinction between the parameter entry tool (a reusable menu script for entering vehicle data) and the grading tool (the actual quiz or homework script). The parameter entry tool is not part of the grading interface; the grade button appears within the homework or quiz script itself.

Student answers and the student ID are stored locally in a data subfolder as .mat files. A known bug caused conflicts when a student ID was saved in two separate files (studentid.mat and answers_so_far), leading the system to use the wrong ID. The fix — implemented in Homework 6 and later — prompts the student to choose which ID to use when a mismatch is detected. As a workaround for earlier assignments, students can delete both storage files and restart fresh.

Sean also clarified that the system is intentionally designed to work outside of Penn State's Canvas environment, allowing non-enrolled users (e.g., students from other institutions or those taking the course independently) to complete assignments without an active Canvas account.

### Relevant Q&A

Question (NameRedacted01): When trying to save Homework 4, clicking "S" does not save the assignment, and there is no visible option to grade it.

Answer (Sean): The "S" option is a bug that will be removed. The grade button is located within the homework script itself, not in the parameter entry menu. Students should run the homework script, which auto-populates answers, then click "Grade" to receive the submission code.

Question (NameRedacted02): The student ID keeps reverting to a different number (e.g., 9000000) even after being changed.

Answer (Sean): This is a known bug where the ID is stored in two separate files. If the answers_so_far file contains the old ID, it overwrites the newly entered one. The fix is to delete both the studentid.mat and the relevant answers_so_far file in the data folder, then restart the assignment fresh. This conflict-detection fix has been deployed in Homework 6 and later quizzes.

Question (NameRedacted03): In Homework 5, what is the relationship between the named vehicle parameters file and the generic vehicleparameters.mat file?

Answer (Sean): When a student completes the vehicle parameter entry script (Homework 4), it saves a named file (e.g., vehicleparameters_2022Acura.mat) and automatically copies it to a generic file called vehicleparameters.mat. This generic file is what all subsequent homeworks and quizzes reference. Line 58 of the parameter script performs this copy automatically.

## Topic 2: Homework 5 — Automated Parking Simulation

Homework 5 requires students to simulate an automated parking maneuver using their individual vehicle parameters. The simulation script loads the vehicleparameters.mat file, applies a standard turning maneuver, and computes the approach distance, curve parameters, and exit path to guide the vehicle into a designated parking spot.

Each student is assigned a unique goal position (X, Y, Z coordinates and orientation angle in radians), which is displayed at the top of the homework problem statement. Students must copy these values into the simulation script at the designated lines (approximately line 86) before running it. Failure to do so results in incorrect output and a failing grade.

Once the simulation runs successfully, students copy the printed distance values into the homework grading script, generate a submission code, and submit via Canvas. The final plot must include the student's initials and be saved as a PNG file.

Sean noted that in a previous semester, students were assigned specific parking spots in an overhead map of Reber Building, but this approach was abandoned due to logistical complexity. The current system assigns each student a coordinate and orientation directly.

### Relevant Q&A

Question (NameRedacted04): Homework 5 is only returning a score of 57% despite completing the assignment.

Answer (Sean): The issue was that (NameRedacted04) had not entered the unique goal position coordinates from the problem statement into the simulation script. Every student has a different target parking location. After entering the correct coordinates and re-running the simulation, (NameRedacted04) received 100%.

## Topic 3: Bicycle Model State Space — Conceptual Clarification

A significant portion of the session addressed a conceptual question from Quiz 15 regarding the number of states in the bicycle model. Sean used a live ChatGPT query to illustrate how AI tools can produce plausible but incorrect answers without deep domain knowledge.

The correct answer for the course context is two states: lateral velocity and yaw rate. This is the standard dynamic bicycle model (also called the single-track model) studied in the course. ChatGPT incorrectly suggested four states, which corresponds to the error-state model — a variant used in feedback control for path tracking that appends lateral position error and yaw angle error to the two base states. This model is covered in advanced courses such as ME 455 and ME 555.

Sean outlined the full taxonomy of bicycle model variants:

- 2-state: Lateral velocity + yaw rate (dynamic bicycle model — course focus)
- 3-state (variant A): X position + Y position + yaw angle (kinematic bicycle model, covered in Homework 3)
- 3-state (variant B): Lateral velocity + yaw rate + longitudinal velocity (dynamic model with speed variation)
- 4-state: 2-state dynamic model + two error states (lateral position error + yaw angle error; used for path tracking automation)
- 5-state (variant A): Lateral velocity + yaw rate + longitudinal velocity + global X/Y velocities (automation without wheel slip)
- 5-state (variant B): Lateral velocity + yaw rate + longitudinal velocity + two wheel rotation states (used for ABS modeling)
- 6-state: Error states combined with dynamic states including longitudinal velocity
Sean emphasized that without domain expertise, the label "third-order model" or "four-state model" is ambiguous, and engineers must ask clarifying questions to determine which specific formulation is being referenced.

### Relevant Q&A

Question (NameRedacted05): Quiz 15 asks how many states are in the bicycle model state space — is the answer 2 or 4?

Answer (Sean): The correct answer for this course is 2 (lateral velocity and yaw rate). The answer of 4 refers to the error-state model used in path-tracking control, which extends the base two-state model with lateral position error and yaw angle error. ChatGPT's answer of 4 is technically valid in a different context but incorrect for the dynamic bicycle model as taught in this course. The quiz had a coding error preventing the entry of the value 5 for another question; this was fixed and students should pull the update from GitHub.

## Topic 4: Vehicle-Specific Parameter Edge Cases

Two students raised questions about how to handle non-standard vehicle configurations when entering parameters in Homework 4.

Rotary Engine (NameRedacted06 — 2004 Mazda RX-8): The RX-8 uses a Wankel rotary engine, which does not have conventional cylinders. Sean advised entering "1" for the cylinder count, as a rotary engine technically has one rotor chamber. He also noted that the horsepower value is the primary parameter used for acceleration calculations in this course. Sean committed to adding a dedicated "Wankel/rotary engine" option to the engine type field in the parameter entry tool. He also discussed the engineering challenges of rotary engines, particularly maintaining rotor seal integrity for emissions compliance.

Mismatched Tire Sizes (NameRedacted07 — 2022 Acura NSX): The NSX has significantly different front and rear tire sizes. Sean acknowledged this as an oversight in the parameter tool and committed to adding separate front and rear tire sidewall fields in a future update. Neither change will require students to resubmit completed homework.

### Relevant Q&A

Question (NameRedacted08): The 2004 Mazda RX-8 has a rotary engine with no conventional cylinders. What value should be entered for engine cylinders?

Answer (Sean): Enter "1," as a rotary engine technically has one rotor. The horsepower value is the more critical parameter for this course's calculations. Sean will add a Wankel engine type option to the parameter tool in a future update.

## Topic 5: Quiz 16 Bug and GitHub Sync Process

Quiz 16 contained a bug where an unrecognized variable fignum caused the script to crash after the first menu interaction. Sean diagnosed the issue live during the session: the variable fignum was referenced in fill_selections (line 21) before being initialized elsewhere in the script. The function name had also been renamed in a more recent version of the code but not yet backported to Quiz 16.

Sean demonstrated the full GitHub push workflow live, including reviewing changed files, discarding unintended changes (such as personal vehicle parameter files and answer storage files), P-coding the corrected scripts, and committing the update. Students were instructed to pull the repository to receive the fix.

As a temporary workaround for students who needed to proceed immediately, Sean advised typing fignum = 1 in the MATLAB command window before running the quiz script. He also noted that once fignum is initialized in a session, subsequent runs of the script will work without the workaround.

### Relevant Q&A

Question (NameRedacted09 / NameRedacted10): Quiz 16 throws an "unrecognized function or variable: fignum" error immediately after the first menu.

Answer (Sean): This is a bug caused by a variable being referenced before initialization. As a workaround, type fignum = 1 in the MATLAB command window before running the script. Sean pushed a fix to GitHub; students should pull the update. If the error persists after pulling, the workaround resolves it for the current session, and subsequent runs will work normally once the variable is initialized.

Question (NameRedacted11): The demo script fails with a "subdirectory does not exist" error.

Answer (Sean): The installation likely failed partway through, leaving only part of the utilities package downloaded. The fix is to close MATLAB, delete the utilities folder and any temporary install files from the repository root, reopen MATLAB, and re-run the demo script to trigger a fresh installation.

## Actionable Next Steps / Assignments

- Exam postponed: The upcoming exam has been moved one week later than originally scheduled (originally Wednesday of next week); the new date falls after Thanksgiving break. Students should confirm the updated date on Canvas.
- Pull GitHub updates: Students should fetch/pull the latest changes from the course GitHub repository to receive bug fixes for Quiz 15 (answer range correction) and Quiz 16 (fignum variable fix).
- Complete Homework 4 (Vehicle Parameter Entry) before attempting any subsequent assignments, as vehicleparameters.mat is required by all later homeworks and quizzes.
- Complete Homework 5 (Automated Parking): Ensure the unique goal position coordinates from the problem statement are entered into the simulation script at the designated lines before running. Save the output plot with your initials as a PNG and submit via Canvas.
- Complete Homework 6 (Dynamic Bicycle Model Simulation): Reference Homework 3 (Kinematic Bicycle Model) as a structural guide, as the two assignments are nearly identical in format.
- Quiz 16: If the fignum error persists after pulling from GitHub, type fignum = 1 in the MATLAB command window as a workaround before running the script.
- Past lecture recordings: Available on the Canvas Syllabus page. Two to three recent recordings are still pending upload; Sean will add them with dates as soon as possible.

## Supplemental Resources

- GitHub Repository: The primary source for all course scripts, quizzes, and homework files. Students must regularly fetch/pull updates to receive bug fixes and new assignments.
- Canvas Syllabus: Location for all lecture recordings, including recordings from Friday sessions and sessions when Sean was absent due to illness. Recordings are hosted on Kaltura and linked from the syllabus.
- ChatGPT / Codex (referenced as a cautionary example): Sean demonstrated a live query to illustrate that AI tools can produce plausible but incorrect answers on nuanced vehicle dynamics questions (specifically, the number of states in the bicycle model). Students are encouraged to develop deep domain knowledge rather than relying on AI-generated answers for technical accuracy.

Attendees: (hidden)