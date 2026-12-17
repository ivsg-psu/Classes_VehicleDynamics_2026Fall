# HW04 Part 2

Meeting summary

## Overview

This session focused on reviewing and demonstrating homework assignments and quizzes related to vehicle dynamics, with an emphasis on preparing students for an upcoming exam. Sean walked through Homework 4 (vehicle parameter entry), an acceleration components quiz, and introduced the automated parking algorithm. The session also provided a preview of upcoming course topics, including bicycle model simulations, highway driving automation, and the perception stack.

### Key Concepts or Theories

- Body-fixed coordinate systems and F = MA limitations: Newton's second law cannot be directly applied when the coordinate system is rotating, as virtual accelerations are introduced that corrupt the equations of motion.
- Coupled equations of motion: When a vehicle rotates in yaw, lateral acceleration becomes coupled to yaw rate and forward velocity, requiring correction terms in the equations of motion.
- Vehicle parameter modeling: A comprehensive set of vehicle parameters (mass, inertia, geometry, tire properties, engine specs) is required to accurately simulate vehicle behavior.
- Automated parking algorithm: A geometry-based algorithm calculates entry distance, arc angle, and exit distance to maneuver a vehicle into a parking spot, using constant-radius arcs or spiral transitions.
- Curvature and Fresnel/spiral curves: Curvature (1/radius) governs steering input; smooth transitions between straight lines and arcs produce spiral curves, which are more realistic than instantaneous curvature changes.
- Dubbins curves: A well-established method of connecting straight lines with constant-radius arcs to find the geometrically shortest path for Ackerman-steered vehicles.
- Automation stack: A layered set of algorithms covering path planning, bicycle model dynamics, steering control (PID/Model Predictive Control), and perception, collectively enabling autonomous driving.

### Important Questions Raised

- Why can F = MA not be used directly in body-fixed rotating coordinate systems?
- Which vehicle motions become coupled when a vehicle rotates only in yaw?
- How does the parking algorithm calculate entry distance, arc angle, and exit distance?
- Why are spiral (Fresnel) curve transitions preferred over instantaneous curvature changes in path planning?
- What material will be covered on the upcoming Exam 2, and how should students prepare?

## Key Takeaways and Summary of Learning Objectives

- Newton's second law (F = MA) requires a non-rotating coordinate system; when applied in body-fixed vehicle coordinates, correction terms must be added to account for virtual accelerations caused by rotation.
- For a vehicle rotating in yaw, lateral acceleration is coupled to both yaw rate and forward velocity — a foundational concept for the bicycle model equations of motion.
- Homework 4 requires students to enter detailed vehicle parameters into a MATLAB script and upload the resulting .mat file to OneDrive; the MATLAB grader automatically awards full credit, but the uploaded file is the actual deliverable Sean evaluates.
- The automated parking algorithm uses a three-step geometric approach: calculate roll-in distance, arc angle, and roll-out distance, and can accommodate both constant-radius arcs and spiral transitions.
- Curvature (1/radius) directly maps to steering wheel angle; smooth curvature transitions (spirals) are necessary because instantaneous curvature changes are physically impossible at non-zero vehicle speeds.
- The automation stack being built throughout the course will ultimately support full path planning, lane keeping, collision avoidance, and comfort-optimized driving.
- Exam 2 will cover the bicycle model, transient response analysis, automated driver material, tire properties, and tire modeling; quiz formats closely mirror exam question formats.

## Topic 1: Homework 4 — Vehicle Parameter Entry

Homework 4 requires students to populate a MATLAB script with detailed parameters for their personal vehicle. Sean demonstrated the full workflow, starting from running the main script (2026 Fall), entering a 7-digit student ID, and navigating the menu system to input vehicle data.

### Parameters Required

Students must enter the following categories of data for their chosen vehicle:

- Mass: Curb mass, gross mass, simulated mass; front and rear axle curb weights
- Inertia: Roll (X), pitch (Y), and yaw (Z) inertias, with curb and gross variants
- Geometry: Wheelbase, front/rear overhang, front/rear track width, vehicle width (with and without mirrors), height, ground clearance, CG-to-rear-axle distance (bicycle model parameter B), CG height above ground
- Tire properties: Sidewall markings, front and rear cornering coefficients (approximately 11; Prius front ~10.2, rear slightly higher)
- Performance: Minimum turn radius, engine displacement, cylinders, peak horsepower, speed and torque at peak horsepower, 0–60 acceleration time

### Submission Requirements

- Running the MATLAB script and reaching the grading screen automatically yields 100% in Canvas.
- The critical deliverable is uploading the vehicleparameters.mat file (and a plain copy named vehicleparameters.mat) to OneDrive, as Sean manually reviews this file to verify completion.
- Students with non-standard vehicles (e.g., motorcycles) may need to create two separate parameter sets, as some simulation prompts (e.g., left tire vs. right tire) may not apply cleanly.
- Estimated completion time: approximately 30 minutes of research and data entry.

### Relevant Q&A

No formal Q&A was recorded for this topic during the session.

## Topic 2: Acceleration Components Quiz — Equations of Motion in Body-Fixed Coordinates

Sean demonstrated the acceleration components quiz, which covers the theoretical basis for why F = MA cannot be directly applied in rotating, body-fixed vehicle coordinate systems.

### Core Concept: Why F = MA Fails in Rotating Frames

Newton's second law holds under two assumptions: (1) the coordinate system must not be accelerating, and (2) the coordinate system must not be rotating. In vehicle dynamics, the coordinate system is fixed to the vehicle body and rotates as the vehicle yaws. This rotation introduces virtual accelerations that corrupt the standard F = MA formulation. The lecture derives a correction factor that, when added to the equations, restores their validity.

### Coupling of Motions

When a vehicle rotates in yaw (about its Z-axis) while having both lateral (V) and longitudinal (U) velocities:

- The equation for lateral acceleration (V-dot) depends on yaw rate (R) and forward velocity (U).
- The equation for longitudinal acceleration (U-dot) depends on yaw rate (R) and lateral velocity (V).
- This coupling generalizes: for any rotation, the two axes orthogonal to the rotation axis become coupled in their equations of motion.

### Relevant Q&A

Question: "What assumption is violated that prevents us from using F = MA in its typical form when writing the equations of motion for a vehicle in body-fixed coordinates?"

Answer (NameRedacted01): The coordinate system must not be rotating. Sean confirmed this is correct, explaining that rotation introduces virtual accelerations that invalidate the standard form of Newton's second law.

Question: "Assuming the vehicle is rotating only in yaw but can have lateral and longitudinal velocities, which motions must be coupled in the equations of motion?"

Answer (NameRedacted02): Lateral acceleration is coupled to yaw rate and forward velocity (answer 1). Sean confirmed this is correct and consistent with the bicycle model formulation.

## Topic 3: Automated Parking Algorithm

Sean introduced the automated parking homework assignment, which uses the vehicle parameters from Homework 4 to simulate a parking maneuver. The algorithm is geometry-based and was described as potentially novel — Sean noted it has not been published in academic literature, though manufacturers are believed to use similar approaches.

### Algorithm Overview

The parking algorithm calculates three quantities:

- Entry distance: How far the vehicle must roll forward (or backward) before initiating the turn.
- Arc angle: The angular extent of the constant-radius (or spiral) arc needed to align the vehicle with the parking spot.
- Exit distance: How far the vehicle must drive forward into the parking spot after completing the arc.

### Geometric Procedure

- A desired turn radius (slightly less than the vehicle's minimum turn radius) is selected.
- The vehicle's trajectory along the arc is simulated using Runge-Kutta integration.
- At each arc angle, the tangent projection distance (X) is calculated.
- The parking spot vector is projected to find the intersection point and arc angle.
- The entry distance is computed as Y − X (where Y is the projection of the starting position onto the parking spot vector).
- The exit distance is computed from the tangent point to the desired parking spot position.

### Curvature and Spiral Transitions

- Curvature = 1/radius; zero curvature = straight line, constant curvature = circular arc.
- Instantaneous curvature changes (straight to arc) are physically impossible at non-zero speed; smooth ramp-up and ramp-down transitions produce spiral (Fresnel) curves.
- The algorithm supports both simple straight-arc-straight transitions and spiral transitions, recalculating entry/exit distances accordingly.
- This approach is a variation of the Dubbins curve technique (connecting points via straight lines and constant-radius arcs), developed in the 1960s–70s, which yields the geometrically shortest path for Ackerman-steered vehicles.

### Connection to Broader Automation Stack

The parking algorithm is a foundational building block. Subsequent topics will extend the same point-to-point path planning concept to high-speed highway driving, incorporating bicycle model dynamics, PID/Model Predictive Control for steering, and eventually a full perception stack (lane detection, obstacle avoidance).

### Relevant Q&A

No formal Q&A was recorded for this topic during the session.

## Topic 4: Exam 2 Preparation Guidance

Sean provided a detailed breakdown of the material covered on Exam 2 in response to a student question.

### Exam 2 Coverage

- Bicycle model (steady-state and transient)
- Transient response analysis (overshoot, undershoot, root locus)
- Automated driver material (vehicle-driver modeling, approximately 2–3 lectures)
- Tire properties and construction (bias ply vs. radial — "tire wars")
- Tire modeling (force generation, aligning torque, camber, magic tire model, similarity methods)

### Topics Not on Exam 2 (Future Material)

- Acceleration and deceleration
- Suspension behavior
- Perception stack
- Route planning and map connectivity

### Quiz Strategy

- Quizzes are randomized per student ID and directly mirror exam question formats.
- Exam 2 questions will reuse and slightly vary quiz questions already seen.
- Additional quizzes will be released in upcoming class sessions; Sean is currently testing them before pushing them to students.

### Relevant Q&A

Question (NameRedacted03): "For the exam, what exactly should we do to prepare for it?"

Answer (Sean): Review all material from the bicycle model through tire modeling. Use the quizzes as the primary study tool, as exam questions are drawn from the same question bank with slight variations.

Question (NameRedacted04): "Are there any more quizzes?"

Answer (Sean): Yes, additional quizzes are being finalized and will be pushed to students over the next few class sessions. They will be worked through together in class, potentially including Monday's session.

## Actionable Next Steps / Assignments

- Homework 4 (Vehicle Parameters): Complete the MATLAB vehicle parameter script for your chosen vehicle. Upload the resulting vehicleparameters.mat file (and a plain copy named vehicleparameters.mat) to OneDrive. Enter the Canvas submission code after reaching the grading screen. Estimated time: ~30 minutes.
- Acceleration Components Quiz: Complete the quiz in MATLAB and submit the code to Canvas. Review the associated lecture PowerPoint for background on body-fixed equations of motion and coupled motions.
- Automated Parking Homework: Upcoming assignment using vehicle parameters from Homework 4. Details to be provided; students should ensure their vehicleparameters.mat file is correctly saved before this assignment is released.
- Exam 2 Preparation: Review bicycle model, transient response analysis, automated driver material, tire properties, and tire modeling. Complete all available quizzes, as exam questions mirror quiz formats.
- Monday Class: Attend for continued tire modeling lecture (magic tire model, similarity methods) and additional quiz sessions. Sean may open more quizzes if time permits.
- Room Cleanup (Sean's action item): Sean to contact Penn State Salvage to arrange removal of chairs from the lab workspace.

## Supplemental Resources

- Vehicle Parameters PowerPoint: Located in the Homework 4 folder within the Vehicle Dynamics repository (titled "How to Find Vehicle Parameters"). Provides guidance on sourcing each parameter, including an explanation of why front and rear tire cornering coefficients differ.
- MATLAB Vehicle Dynamics Utility (VD Core class): Contains all parking-related functions under a parking subfolder, including Parking Calculate Entry, Arc, and Exit Paths with built-in plotting. Students will use this directly in the automated parking homework.
- Dubbins Curve literature: Referenced as foundational background for the parking and path-planning algorithms. Developed in the 1960s–70s; widely available in robotics and vehicle dynamics literature.
- ME 456 Robotics Course materials: Relevant for students concurrently enrolled; concepts such as differential drive bias correction, image processing, QR code recognition, and artificial neural networks for sign detection overlap with topics discussed after class.

Attendees: (withheld)