# Homework 03: RungaKuttaKinematics

Meeting summary

## Overview

This session focused on a hands-on walkthrough of Homework 3 (Runge-Kutta Kinematics) for a vehicle dynamics course. Sean guided students through working with CSV data files in MATLAB, using the kinematic bicycle model via the VDClass library, running numerical simulations of a vehicle's circular trajectory, and submitting assignments through the course's grading system. The session also previewed upcoming assignments and course topics, including Ackermann steering, maneuver trees, and autonomous vehicle path planning.

### Key Concepts or Theories

- CSV (Comma-Separated Values) file handling: Importing and converting GPS/position data from Excel into MATLAB variables for plotting
- VDClass Library: A production-level vehicle dynamics class library developed by Sean's PhD student, containing reusable code for kinematic and dynamic vehicle models
- Kinematic Bicycle Model: A simplified vehicle model that uses velocity inputs and steering angle to compute vehicle trajectory via numerical integration, without full dynamic equations
- Runge-Kutta 4 (RK4) Solver: A numerical integration method used to solve the kinematic bicycle model equations over time
- Ackermann Geometry: The geometric relationship between steering angle, vehicle wheelbase, and turning radius, expressed as: tan(steering angle) = wheelbase / radius
- Simulation Verification: The practice of comparing numerical simulation results to hand-calculated expected values to validate code correctness
- Breakpoints and Debugging: Using MATLAB breakpoints to pause code execution and inspect intermediate variable states

### Important Questions Raised

- How should students handle GPS data stored in CSV format rather than MAT files when completing homework assignments?
- What steering input value should each student use, and how is it determined from their Canvas ID?
- How is the vehicle wheelbase determined, and is there a single correct value expected by the grader?
- How does the simulation's numerical accuracy compare to real-world vehicle positioning requirements?
- What is the recommended workflow for completing and submitting homework assignments?

## Key Takeaways and Summary of Learning Objectives

- Students learned how to import CSV-formatted data into MATLAB by copying values from Excel and wrapping them in a MATLAB matrix variable, as an alternative to programmatic file reading
- The VDClass library provides production-level vehicle dynamics code used in Sean's active research, and students are now working directly with that codebase
- The kinematic bicycle model integrates velocity inputs over time using the RK4 solver to produce an XY vehicle trajectory
- Simulation results should always be verified against hand calculations; in this case, the expected turning radius from the Ackermann formula was confirmed to match the simulated radius to five decimal places
- Practical vehicle positioning accuracy targets 10 centimeters (lane marker width) for real-world autonomous driving applications
- Each student's steering input is the second digit of their Canvas ID (in degrees); if that digit is 0, use 10 degrees instead
- The vehicle wheelbase should be looked up for the student's chosen vehicle; the grader uses whatever value the student enters, so there is no single correct answer
- Submitting a partial or incomplete homework attempt still earns most of the available points; students are encouraged to submit even if they cannot complete every step
- Upcoming assignments include the Ackermann Steering Angle homework and a new high-speed steady-state quiz (Quiz08), which serves as exam practice
- Future course topics will cover maneuver trees, kinematic parking, the dynamic bicycle model for highway driving, model blending, campus-level mission planning, rollover stability, and suspension behavior

## Topic 1: CSV Data Handling in MATLAB

Students working on the previous initials-plotting homework encountered issues when their GPS data was saved as CSV files rather than MAT files. Sean demonstrated a practical workaround that avoids the need to learn MATLAB's readtable command.

The process involves opening the CSV file in Excel, identifying the latitude and longitude columns, copying them side by side, pasting the raw numbers into a MATLAB script, and wrapping the pasted data in square brackets with a variable assignment (e.g., data = [ ... ];). This creates a standard MATLAB matrix that can be used directly in the homework script by assigning it to the positions_and_speeds variable and commenting out the file-loading loop.

Sean noted that for students who prefer a fully programmatic approach, MATLAB's readtable command or AI coding assistants such as GitHub Copilot can generate the necessary code quickly. The manual copy-paste method was presented as the fastest and most accessible solution for immediate use.

### Relevant Q&A

No specific Q&A exchange occurred on this topic during the session; the explanation was delivered as a direct demonstration in response to previously received student emails.

## Topic 2: Homework 3 – Kinematic Bicycle Model Walkthrough

Sean walked through the Homework 3 script step by step, explaining the purpose of each section and demonstrating how to run, verify, and submit the assignment.

Script Structure and Setup

The homework script is built on top of the VDClass library, a collection of vehicle dynamics functions originally written by one of Sean's PhD students approximately five years ago. The library is automatically installed when students run the main course setup script (demo2026), and it is stored in the Utilities subfolder. The specific component used in this homework is the kinematic bicycle model, implemented in both MATLAB and Simulink versions.

Key initialization steps include:

- Setting all initial states to zero
- Choosing a time step of 0.001 seconds (100 times smaller than the expected maneuver duration of ~1 second) to ensure a smooth trajectory
- Defining a simulation duration of approximately 60 seconds
- Specifying a constant steering input based on the student's Canvas ID
Steering Input Assignment

Each student's steering input is the second digit of their Canvas ID, entered in degrees (not radians). If the second digit is 0, students should substitute 10 degrees to avoid a trivial straight-line result. Sean acknowledged he had omitted this instruction from the written problem description and committed to adding it.

Vehicle Parameters

Students must look up the wheelbase of a vehicle of their choice. Sean demonstrated searching online for the wheelbase of a 2013 Prius, finding a value of 2,700 mm (2.7 meters). The grading system records whatever value the student enters, so there is no single correct answer, but unrealistic values will be visually apparent in the resulting plots.

Running the Simulation

The RK4 solver is called with the vehicle parameters and steering inputs, and it produces an XY trajectory plot labeled "East vs. North Position." Students are required to add their initials to the plot title and export the figure as a PNG file before submission.

Verification

Sean demonstrated verifying the simulation by computing the expected turning radius using the Ackermann formula (radius = wheelbase / tan(steering angle in radians)) and comparing it to the maximum X-position from the simulated trajectory. The two values agreed to five decimal places, corresponding to hundredths-of-a-millimeter accuracy. An assert statement in the script enforces that the rounded values match to two decimal places before the code proceeds.

Finding the Y-Position at 30 Seconds

The homework requires students to report the vehicle's Y-position at exactly 30 seconds (or the next available time step). This is accomplished using MATLAB's find command to locate the first index where simulation time is greater than or equal to 30 seconds, then extracting all state values at that row. The resulting Y-value must be entered into the grading prompt.

Submission Workflow

Students run the grading function, enter their answers at each prompt, provide the path to their saved PNG file, and then instruct the system to grade and submit. The system compresses the homework folder into a ZIP file and prompts the student to copy it into their designated OneDrive folder (organized by Canvas ID). Partial credit is awarded for each correctly answered prompt, so submitting an incomplete attempt is always preferable to not submitting.

### Relevant Q&A

Question (NameRedacted01): Where do we find the steering input value, and is it based on our Canvas ID?

Answer (Sean): Yes. The steering input is the second digit of your Canvas ID, entered in degrees. If that digit is 0, use 10 degrees instead. Sean confirmed he had forgotten to include this in the written assignment and would add it to the problem description.

Question (NameRedacted02): For the wheelbase, do we just look that up ourselves?

Answer (Sean): Yes. Look up the wheelbase for your chosen vehicle online. The grader uses whatever number you enter, so there is no single correct or incorrect value. Entering an obviously unrealistic number will be noticeable in your plots.

## Topic 3: Upcoming Assignments and Course Roadmap

Sean provided a preview of assignments and topics that are either already active or will be released shortly.

Ackermann Steering Angle Homework

This assignment asks students to use the bicycle or four-wheel model to calculate Ackermann geometry for the front tires. Sean noted a known rounding bug that may prevent some students from achieving 100% in rare cases and asked affected students to contact him directly.

Quiz 08 – High-Speed Steady-State Questions

A new quiz covering high-speed steady-state vehicle behavior was made available the morning of the session. It is intended as exam practice for the upcoming exam. Students can change their student number within the quiz to generate different question sets for additional practice, but must ensure they submit using their own Canvas ID.

Future Course Topics

- Maneuver tree assignment: kinematic parking lot maneuvers
- Dynamic bicycle model: highway-speed driving simulations
- Model blending: transitioning between the kinematic and dynamic bicycle models
- Campus-level mission planning: map-based path planning and autonomous navigation
- High-speed stability: rollover analysis
- Suspension setup and behavior: racing-oriented vehicle dynamics content
Sean emphasized that students are already working with production-level research code and are close to beginning their first vehicle automation tasks.

### Relevant Q&A

Question (NameRedacted03): Assignments after Homework 1 are not appearing in the repository.

Answer (Sean): Sean asked (NameRedacted03) to stay after class to troubleshoot the GitHub synchronization issue individually.

## Actionable Next Steps / Assignments

- Complete and submit Homework 3 (Runge-Kutta Kinematics): run the kinematic bicycle model script, use the second digit of your Canvas ID as the steering input in degrees (substitute 10 if the digit is 0), look up your vehicle's wheelbase, add your initials to the plot title, export the plot as a PNG, and submit via the grading function to your OneDrive folder
- Complete the Ackermann Steering Angle Homework, which is currently active; contact Sean if you cannot achieve 100% due to the known rounding bug
- Run Quiz 08 (High-Speed Steady-State), posted after this session, as exam practice; you may change your student number to generate additional practice sets, but submit only with your own Canvas ID
- Sync your GitHub repository to ensure all current assignments are visible; contact Sean if assignments after Homework 1 are missing
- Students who had trouble with the CSV file format for the previous initials homework should apply the copy-paste technique demonstrated in this session

## Supplemental Resources

- GitHub Copilot / AI coding assistants: Recommended for generating MATLAB code examples, such as how to load a CSV file using readtable; Sean demonstrated querying Copilot live during the session
- Online vehicle specification databases: Used to look up vehicle wheelbase values (e.g., searching "wheelbase of a 2013 Prius" returns 2,700 mm); students should use a similar search for their chosen vehicle
- VDClass Library documentation and demo scripts: Located in the Utilities subfolder of the course repository; includes comparison scripts for validating MATLAB implementations against Simulink implementations

Attendees: (withheld)