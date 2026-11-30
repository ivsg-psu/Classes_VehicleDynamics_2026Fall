# Higher Order Dynamics

Meeting summary

## Overview

This session was a live, interactive coding and quiz review class for a Vehicle Dynamics course. The instructor, Sean, walked students through six quizzes covering topics including experimental vs. simulated vehicle data, bicycle model dynamics, higher-order vehicle dynamics, model-free driving controllers, tire properties, and camber/aligning moment behavior. Sean also demonstrated GitHub repository management, MATLAB setup procedures, and AI tool usage for programming. The session concluded with individual troubleshooting for students experiencing MATLAB and file management issues.

### Key Concepts or Theories

- Experimental vs. Model-Predicted Data: Experimental data is always noisy due to real-world sensor vibration; model/simulation data is smooth.
- Lateral Velocity vs. Yaw Rate: Yaw rate responds in the direction of steering input; lateral velocity exhibits non-minimum phase behavior (initially moves opposite to the steering direction).
- Bicycle Model Validity: The linear bicycle model is valid for lateral accelerations of approximately 0.3–0.4G; it breaks down during emergency maneuvers or on icy surfaces.
- 7 Degree of Freedom (7DOF) Vehicle Model: Comprises longitudinal, lateral, and yaw motion plus the rotation of each of the four wheels.
- Tire Relaxation Length: Approximated as cornering stiffness divided by lateral stiffness (C/K); governs the lag in tire lateral force response.
- Aligning Moment: Negative at low slip angles, becomes positive at high slip angles; positive aligning moments can be dangerous and are addressed using a kingpin axis with mechanical trail.
- Ideal Tire Properties: Very large radius, thin near the rim, squishy vertically, and stiff laterally.
- AI Tools for Programming: Tools such as Claude and Codex can accelerate development but require structured, well-decomposed code to function reliably.
- GitHub Repository Management: Conflicts between local and remote files can be resolved by discarding local changes or storing student work in the designated Student Work folder.

### Important Questions Raised

- How can students distinguish experimental data from model-predicted data in vehicle dynamics plots?
- Under what conditions does the linear bicycle model become invalid?
- Why does a driver look ahead (lead controller) rather than reacting to current position only?
- Why is feedback of lateral position alone insufficient for vehicle path tracking?
- Why is it advantageous for a tire to be thin near the rim?
- How does the kingpin axis address the danger of positive aligning moments?
- How do AI tools benefit and limit programming workflows, and what are the cost implications?

## Key Takeaways and Summary of Learning Objectives

- Experimental vehicle data is always noisy; simulation/model data is smooth — this distinction is critical for data analysis.
- Lateral velocity exhibits non-minimum phase behavior (moves opposite to steering direction initially), while yaw rate follows the steering direction immediately.
- The bicycle model is valid for lateral accelerations of 0.3–0.4G; it fails during emergency maneuvers or on low-friction surfaces such as ice.
- The 7DOF vehicle model includes longitudinal, lateral, and yaw motion plus the rotation of all four wheels.
- Tire relaxation length (C/K) determines the lag in lateral force buildup after a sudden change in slip angle.
- Aligning moment transitions from negative to positive as slip angle increases; the kingpin axis is used to counteract dangerous positive aligning moments.
- An ideal tire is large in radius, thin near the rim, compliant vertically, and stiff laterally.
- AI programming tools are powerful but require well-structured, modular code to be effective; they can be expensive to use at scale.
- Students should store their work in the Student Work folder to avoid GitHub sync conflicts.
- Vehicle parameter files must be correctly named (vehicleparameters.mat) and placed in the data folder for the grading system to function.

## Topic 1: Experimental vs. Model-Predicted Vehicle Data (Quiz 17)

Students analyzed plots of vehicle response to a pseudorandom binary sequence (PRBS) steering input. The PRBS input mimics realistic driving behavior — small, random steering corrections that are mean-returning over time. Each student received a unique set of plots generated from their individual student ID.

Two key identification rules were emphasized:

- Noise level: Experimental data is always noisy due to sensor vibration on a moving vehicle. Simulation/model data is smooth. Any smooth trace is model-predicted; any noisy trace is experimental.
- Directional behavior: Yaw rate follows the steering direction immediately. Lateral velocity is non-minimum phase — it initially moves opposite to the steering input before correcting. This characteristic repeats consistently throughout the time series and serves as a reliable identifier.
Students worked through identifying which of four color-coded traces corresponded to experimental yaw rate, experimental lateral velocity, simulated yaw rate, and simulated lateral velocity. (NameRedacted01), (NameRedacted02), and (NameRedacted03) participated in answering questions, with Sean clarifying the non-minimum phase concept and distinguishing between bicycle and ground vehicle dynamics.

### Relevant Q&A

Question (NameRedacted04): Is the non-minimum phase behavior the same concept as on a bicycle, where you jerk one way and then the other?

Answer (Sean): On a bicycle, roll angle drives most of the directional motion and steering goes opposite. On a ground vehicle, it is lateral velocity that exhibits non-minimum phase behavior, not yaw rate. Use the vehicle model for this context, not the bicycle model.

## Topic 2: Higher Order Dynamics and Bicycle Model Validity

This quiz covered the operating range and limitations of the linear bicycle model, as well as the structure of higher-order vehicle models.

Key points discussed:

- 0.05–0.1G: Light highway driving; well within bicycle model validity.
- 0.1–0.2G: Approximate friction limit on snow; still manageable with gentle inputs.
- 0.3–0.4G: Boundary between wet road and icy conditions; bicycle model begins to break down.
- 0.8–1.0G: Full tire lockup; ABS activation; bicycle model completely invalid.
- The bicycle model assumes a linear tire model and fails whenever tires squeal or slide significantly.
- The 7DOF model consists of longitudinal, lateral, and yaw motion plus the independent rotation of each of the four wheels.
(NameRedacted05), (NameRedacted06) (answering as NameRedacted07), and (NameRedacted08) participated in answering questions during this section.

### Relevant Q&A

Question (Sean to NameRedacted09): Which condition is least appropriate for using the linear bicycle model — gentle steady cornering, an emergency maneuver, a parameter study on CG effects, or a lane change at 0.1G?

Answer (NameRedacted09): An emergency maneuver (option 2). Sean confirmed: any maneuver that causes tire squeal invalidates the bicycle model.

## Topic 3: Model-Free Driving Controllers

This section addressed driver model concepts, including lead controllers and path tracking error definitions.

Key points:

- Lead controller / look-ahead time (TL): Drivers look approximately 2 seconds ahead. This adds phase to the control loop, meaning the driver acts on future information rather than past information, improving response and stability.
- Lateral position feedback alone is insufficient for vehicle steering because heading angle (the direction the vehicle is pointing) is also required. Without heading information, the vehicle cannot be steered correctly along a path.
- Path tracking error is defined by two components:

- Cross-track error: Perpendicular distance from the vehicle's center of gravity to the nearest point on the desired path.
- Heading error: Angle between the vehicle's yaw angle and the tangent direction of the path.

(NameRedacted10), (NameRedacted11), and (NameRedacted12) participated in answering questions in this section.

### Relevant Q&A

Question (Sean to NameRedacted13): What is the purpose of looking ahead of the vehicle rather than reacting to current position?

Answer (NameRedacted13): Option 2 — it adds phase to the control loop, allowing the driver to act on future path information rather than past information.

## Topic 4: Tire Properties

This section reviewed the historical development of tires and the physical properties that define an ideal tire.

Key points:

- **Spoked wheels (~**2000 BC): Enabled chariot technology by allowing lighter and more compliant wheels compared to solid wooden wheels.
- Steel-spoked bicycle wheels: Solved the problem of harsh ride quality associated with wooden spokes; inflated rubber tires further improved ride comfort.
- Ideal tire characteristics: Very large radius (for obstacle clearance), thin near the rim (to minimize rotational inertia), compliant vertically (for ride quality), and stiff laterally (for handling).
- Rotational inertia scales with the square of the radius, so minimizing mass at the rim significantly reduces the energy required for acceleration. This is why low-profile tires improve acceleration performance despite their drawbacks in ride quality and durability.
(NameRedacted14), (NameRedacted15), and (NameRedacted16) participated in answering questions.

### Relevant Q&A

Question (NameRedacted17): Why is it beneficial for a tire to be thin near the rim?

Answer (Sean): Mass located at the rim contributes to rotational inertia, which scales with radius squared. Reducing rim mass significantly lowers the effective inertia the engine must overcome during acceleration. This is why race cars use low-profile tires despite their poor ride quality and durability.

## Topic 5: Tire Relaxation Length and Time Constant

This section covered the dynamic lag in tire lateral force generation following a sudden change in slip angle.

Key points:

- When a tire is placed on the ground at an angle, it does not immediately generate full lateral force. The sidewalls must deflect, and the contact patch must rotate. The lag is approximately 1–1.5 tire revolutions.
- Tire relaxation length formula: L = C / K, where C is cornering stiffness (N/rad) and K is lateral stiffness (N/m).
- Example: C = 12,000 N/rad, K = 4,000 N/m → relaxation length = 3 meters.
- Time constant: τ = relaxation length / vehicle speed. At 20 m/s with a 3-meter relaxation length, τ = 0.15 seconds (option 4 in the quiz).
(NameRedacted18) and (NameRedacted19) participated in answering questions.

### Relevant Q&A

Question (Sean): Why does actual tire lateral force lag the steady-state force when slip angle changes suddenly?

Answer (NameRedacted20, confirmed by Sean): The sidewalls take time to deflect, and the lag is typically about 1 to 1.5 revolutions of the tire.

## Topic 6: Camber, Aligning Moment, and Kingpin Axis

This final quiz section addressed aligning moment behavior and the role of the kingpin axis in vehicle stability.

Key points:

- Aligning moment behavior: At low slip angles, aligning moment is negative (self-centering). As slip angle increases, aligning moment becomes positive, which is potentially dangerous because it causes the steering to turn further in the direction of the slip rather than returning to center.
- Kingpin axis: Vehicles use an inclined kingpin axis to create mechanical trail, which counteracts positive aligning moments and keeps steering stable.
- Without a kingpin axis: Positive aligning moments cause the steering to amplify, leading to runaway steering behavior, as demonstrated in a simulation shown in a prior lecture.
(NameRedacted21), (NameRedacted22), and (NameRedacted23) participated in answering questions.

### Relevant Q&A

Question (Sean to NameRedacted24): In the simulation without a kingpin axis, what happened to the steering?

Answer (NameRedacted24): Positive aligning moments resulted in more steering (option 1) — the tires turned further rather than returning to center, demonstrating the instability caused by the absence of a kingpin axis.

## Topic 7: MATLAB Setup, GitHub Management, and File Troubleshooting

A significant portion of the session was dedicated to live troubleshooting of MATLAB installation, GitHub sync conflicts, and homework file management.

Key points and resolutions:

- GitHub conflicts: If local files differ from the repository, GitHub Desktop will flag conflicts. Students should use the Student Work folder for all personal files to avoid future conflicts. Discarding changes on non-essential files resolves most sync issues.
- Installer update: The updated installer now performs a lightweight check against GitHub before downloading, preventing students from hitting GitHub's rate limit of 100 pulls per hour.
- vehicleparameters.mat: This file must exist in the data folder with the exact name vehicleparameters.mat for the grading system to locate it. It is automatically created by the vehicle parameter entry homework but must also be manually uploaded to the OneDrive submissions folder.
- Duplicate file issue (NameRedacted25): Running a script by clicking directly in MATLAB (rather than through the main launcher) caused MATLAB to prioritize a duplicate file in the submissions folder. Resolution: delete the duplicate, exit and restart MATLAB, then relaunch via the main script.
- Space character in folder name: A trailing space entered during menu input caused file path errors. Sean noted this is a known bug that will be patched.
- Missing .mat extension: (NameRedacted25) encountered a save error because the file extension .mat was omitted from the filename. Adding the extension resolved the issue.
- Byungjoo Choi's issue: A space character accidentally entered after the student ID number in the menu caused a directory-not-found error. Re-entering the ID without the trailing space resolved the problem.

### Relevant Q&A

Question (NameRedacted26): If we use another student's ID number to generate a different quiz, as long as we don't submit, are we fine?

Answer (Sean): Yes. The submission process only packages files for manual upload to Canvas or OneDrive. Nothing is pulled from a student's computer without their explicit action. Sean emphasized this as a firm ethical boundary and encouraged students to be aware of similar boundaries in their own future programming careers.

## Actionable Next Steps / Assignments

- Complete all six posted quizzes (Quiz 17 through the camber/aligning moment quiz) before the Thanksgiving break. Students may use different student ID numbers to generate new question variants for additional practice; up to 20 unique variations exist per quiz bank.
- Ensure vehicle parameter entry (Homework 4) is complete and that the vehicleparameters.mat file is saved in the data folder and uploaded to the OneDrive submissions folder.
- Place all personal student work in the Student Work folder within the repository to avoid future GitHub sync conflicts.
- Attend the next online session on Friday for a live homework coding session covering the automated parking and bicycle dynamics assignments.
- Students who have not yet completed vehicle parameter lookup and entry should do so before Friday's session, as it is required for Homework 5.
- The exam has been moved to Wednesday after Thanksgiving break.

## Supplemental Resources

NA

Attendees: (hidden)