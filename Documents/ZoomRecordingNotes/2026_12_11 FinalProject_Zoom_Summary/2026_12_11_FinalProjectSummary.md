#  Final Project (notes transcribed by Zoom)

Meeting summary

## Overview

This session covered three main areas: final exam scheduling, an introduction to the final project using AI-assisted vehicle dynamics simulation, and a brief lecture on suspension kinematics. The course, focused on vehicle dynamics, is wrapping up its semester with students being introduced to AI agent tools (specifically Claude) integrated with MATLAB to perform complex routing and simulation tasks. The suspension kinematics portion introduced key design concepts such as anti-squat and anti-dive, rounding out the semester's technical content.

### Key Concepts or Theories

- AI-Human Collaboration ("Centaur" Model): The idea that neither the AI agent nor the human engineer alone can solve complex problems, but working together they can achieve results that would otherwise take significantly longer.
- OpenStreetMaps (OSM) Routing: A public database used to map road connectivity, enabling point-to-point route planning for vehicle simulations.
- 7DOF Vehicle Dynamics Model: A seven-degree-of-freedom model used to simulate vehicle behavior along a planned route.
- Suspension Kinematics: The study of how wheels move relative to the chassis, including the geometric relationships that govern vehicle behavior under acceleration and braking.
- Anti-Squat and Anti-Dive: Suspension design characteristics that minimize pitch under throttle and braking, respectively, determined by the ratio of suspension attachment point geometry (E/D) relative to center of gravity height and wheelbase length.
- Jacking: A dangerous suspension phenomenon, particularly in rear-wheel-drive vehicles, where the suspension geometry causes the vehicle body to lift during cornering, leading to catastrophic oversteer.

### Important Questions Raised

- How do you give an AI agent access to a specific code repository in Claude?
- What is the difference between Claude's chat interface and code interface, and which is more appropriate for this project?
- Which specific folders within the course repository should be made accessible to the AI agent?
- Can the AI agent independently solve the full project without human guidance and task decomposition?
- Are there autonomous vehicle racing competitions emerging, and what are the physical limits of removing the human driver?

## Key Takeaways and Summary of Learning Objectives

- Final exam scheduling was confirmed across three primary time slots: Monday morning (10:30 AM–1:00 PM), Monday afternoon (2:30–4:00 PM), and Tuesday afternoon.
- The final project involves using an AI agent (Claude or equivalent) in conjunction with MATLAB and the course's vehicle dynamics code repository to simulate and optimize a vehicle route.
- AI agents are powerful tools when a human engineer properly decomposes complex tasks into manageable steps; the agent cannot solve large, undefined problems independently.
- The AI-generated simulation demonstrated a route from Reber Building to the Creamery, achieving a time of approximately 57.7 seconds using a driver model, compared to a theoretical tire-limited maximum.
- Suspension kinematics, specifically the E/D attachment point ratio, governs key vehicle behaviors including anti-squat, anti-dive, and jacking.
- Students are expected to understand the general suspension geometry ratios and their relationship to vehicle behavior under acceleration and braking.

## Topic 1: Final Exam Scheduling

The session opened with Sean coordinating final exam time slots among students. Several constraints were identified, including conflicts with other exams such as heat transfer. Three primary time slots were confirmed:

- **Monday Morning (10:30 AM – ~**1:00 PM): Extended to accommodate students finishing other exams. Students confirmed for this slot include Garrett, Kyle, Evan, Taylor, Krishna, Palak, Ryan, Carter, Salam, and Jenna (arriving after her heat transfer exam at noon).
- Monday Afternoon (2:30 – 4:00 PM): Confirmed for Addison, Jacob, Nicholas, Isaac, Byungjoo, and Minal.
- Tuesday Afternoon: Confirmed for Avery and Dylan.
- Wednesday and Friday slots were removed from consideration due to lack of interest.
Students who did not respond during the session were advised to stay after class to confirm their preferred slot.

## Topic 2: Final Project – AI-Assisted Vehicle Dynamics Simulation

Sean demonstrated a final project example in which an AI agent (Claude, using the Opus 5.5 model) was used to generate MATLAB code that simulated a vehicle driving as fast as possible from Reber Building to the Creamery on Penn State's campus.

How the Simulation Was Built:

- OpenStreetMaps data for the Penn State campus was downloaded to provide road connectivity.
- The AI agent was pointed at the course's vehicle dynamics code repository (VD Class repo) and given a series of decomposed tasks: download the map, create a route, plug in the 7DOF vehicle dynamics model, analyze tire forces, and optimize speed.
- The agent completed the task in approximately 17 minutes, starting 15 minutes before class.
Key Results:

- The simulated vehicle achieved a route time of approximately 57.7 seconds.
- A theoretical maximum (gray line) representing tire-limited performance at every point was plotted alongside the driver model result (blue line), illustrating that even an optimized driver cannot fully match the theoretical limit.
- The AI flagged a colorblind accessibility concern with the red/green speed visualization and automatically generated an alternative colorblind-friendly plot — a consideration Sean noted he would not have thought of independently.
Code Components Used by the Agent:

The agent autonomously identified and utilized existing course code, including:

- The brushed tire model
- The Runge-Kutta solver (introduced in Homework 2)
- The driver model (from a recent homework)
- The GPS conversion library (used in a prior assignment)
- A proportional speed controller
AI Tool Guidance for Students:

- Students should use the code interface in Claude if available, or the chat interface with a folder attached on the free version.
- The recommended folders to share with the agent are: functions, data, documents, and large data (if applicable).
- Students should not allow the agent to modify the original class repository; instead, they should copy the folder to a separate project directory before granting write access.
- Task decomposition is critical: breaking a large problem into steps A, B, and C allows the agent to succeed where it would otherwise fail on the full task X.
- Multiple AI tools are viable, including Claude (Anthropic), OpenAI Codex, and Google's equivalent tools.
The "Centaur" Concept:

Sean emphasized that the combination of human engineering judgment and AI capability produces results neither could achieve alone. The engineer's value lies in knowing how to set up the problem, define the steps, and manage the interfaces — not in writing every line of code.

### Relevant Q&A

Question (Anthony): Is this all running on Claude, or did you make Claude generate code for MATLAB?

Answer (Sean): Everything is MATLAB. Claude was instructed to write MATLAB code, and that is what it produced. The AI tool is not needed after the code is generated.

Question (Anthony): Exactly which files did you feed the agent?

Answer (Sean): The entire VD Class repository was selected as the working directory. The agent crawls through all files in that folder — particularly functions, data, and documents — and determines how to use them autonomously.

Question (Avery): How do you give Claude access to the code, and does it work on the free version?

Answer (Sean): In the code interface, select a folder at the bottom of the screen before typing. On the free version, use the chat interface, go to Projects, and use "Add Folder" to attach the course repository. The chat interface works well for this assignment and in some ways is better suited for projects involving multiple code sets.

Question (Anthony): Which folders should the agent be allowed to access?

Answer (Sean): The functions, data, documents, and large data folders. Folders such as submissions should be explicitly off-limits so that the distinction between student work and AI-generated code is preserved.

## Topic 3: Suspension Kinematics – Anti-Squat, Anti-Dive, and Jacking

Sean introduced the final technical topic of the semester: suspension kinematics, focusing on how the geometric placement of suspension attachment points determines vehicle behavior under longitudinal forces (acceleration and braking).

Jacking:

Jacking is a dangerous phenomenon primarily associated with rear-wheel-drive vehicles with pivoting axles. During cornering, the suspension geometry can cause the tire to push itself under the vehicle, lifting the body and causing catastrophic oversteer. This is a known cause of serious vehicle accidents.

The E/D Ratio:

The core concept is the ratio of two suspension attachment point locations, E and D, measured from:

- The bottom of the tire for solid axle suspensions
- The middle of the tire for independent suspensions
This ratio (E/D) defines a slope. When plotted, it produces a line, and mounting the suspension arm at any point along this line produces a specific, predictable vehicle behavior.

Key Behaviors Defined by the Ratio:

- Anti-Squat: When the E/D ratio equals the ratio of center-of-gravity height to wheelbase length, the rear suspension is designed so that the vehicle body does not squat under acceleration. This is particularly valuable in drag racing to prevent the front of the vehicle from lifting.
- Anti-Dive: A similar geometric design applied to the front suspension so that the vehicle does not pitch forward under braking, keeping the vehicle level and improving driver comfort and control.
Sean noted that the recorded lecture will walk through the full derivation across approximately 10 slides, and students are expected to understand the general ratios and their associated vehicle behaviors. A quiz will be provided to assess this understanding.

### Relevant Q&A

No specific Q&A was recorded for this topic during the session. Sean indicated that a recorded lecture covering the full derivation will be made available.

## Actionable Next Steps / Assignments

- Final Exam: Students should confirm their preferred time slot (Monday morning, Monday afternoon, or Tuesday afternoon) with Sean. Students who did not respond during the session should follow up after class.
- Final Project: Students should clone the VD Class repository, set up Claude (or an equivalent AI agent) with access to the functions, data, and documents folders, and use the AI agent to simulate a vehicle route of their choosing. The example script demonstrated in class will be added as a demo item in the VD Class repository.
- Suspension Kinematics Quiz: A recorded lecture on suspension kinematics (anti-squat, anti-dive, jacking, and the E/D ratio) will be released. Students should review it and complete the associated quiz, which will cover the general suspension geometry ratios and their effects on vehicle behavior.
- Next (Final) Class: Sean will hold a final session for goodbyes and any remaining questions.

## Supplemental Resources

- VD Class Repository (GitHub): The course vehicle dynamics code repository used throughout the semester. Students should clone this repo and use it as the working directory for the final project. A new demo script demonstrating the AI-assisted routing simulation will be added by Sean.
- OpenStreetMaps (OSM): A free, public map database used for road connectivity data. OSM maps of race courses are also available for students interested in simulating race track scenarios.
- Claude (Anthropic): The AI agent tool demonstrated in class, using the Opus 5.5 model. Available at claude.ai. The code interface is recommended for advanced use; the chat interface with folder attachment is suitable for the free tier.
- OpenAI Codex: An alternative AI coding tool mentioned as a viable option for the final project, noted to perform comparably to Claude for this type of task.
- 3D Vehicle Animation Library: A separate MATLAB library (not yet distributed to students) capable of rendering 3D vehicle mesh animations with suspension movement, lighting, and various driving scenarios. Sean indicated this may be made available to interested students.


