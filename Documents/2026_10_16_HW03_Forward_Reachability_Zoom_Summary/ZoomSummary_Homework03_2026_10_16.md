# HW03 - Forward Reachability

Meeting summary

## Overview

This lecture focused on vehicle dynamics simulation tools and their connection to broader concepts in automation, matrix mathematics, and artificial intelligence. Sean introduced the Forward Reachability Tree as a foundational utility for vehicle automation, demonstrated how Runge-Kutta differential equation solutions can be converted into matrix transformation operations for computational efficiency, and connected these engineering concepts to modern GPU computing and AI model architecture. The session served as a bridge between vehicle behavior simulation and upcoming topics in vehicle automation and steering control.

### Key Concepts or Theories:

- Forward Reachability Tree: A visualization tool showing all possible vehicle trajectories from a given position across a range of steering inputs
- Transformation Matrices: Mathematical representations of rotation and translation operations that can replace sequential ODE solving with parallelizable matrix multiplication
- Degree of Freedom Models: 2-DOF and 5-DOF bicycle models representing varying levels of vehicle behavior complexity, including tire lockup and friction-aware driving
- Simulation Time Steps: Chassis dynamics captured at 100 Hz; tire behavior requiring 1,000 Hz; powertrain/combustion events requiring 10,000+ Hz
- GPU Parallelism: Graphical processing units optimized for matrix multiplication, enabling massive parallel computation versus sequential CPU-based ODE solving
- AI as Matrix Operations: The conceptual link between transformation matrices, neural network weights, and differential equation approximation

### Important Questions Raised:

- Why is the 4-second preview distance significant for both human drivers and autonomous vehicle sensor design?
- How does converting ODE solutions into transformation matrices enable faster vehicle trajectory prediction?
- What are the trade-offs between memory usage and computational speed when storing transformation matrices?
- How does the underlying mathematics of matrix multiplication connect vehicle simulation, GPU hardware, video game engines, and modern AI models?

## Key Takeaways and Summary of Learning Objectives

- The Forward Reachability Tree is a core utility for vehicle automation, visually representing all reachable trajectories from a given vehicle state across a range of steering inputs.
- The kinematic bicycle model serves as the foundation for increasingly complex models (2-DOF, 5-DOF) that add speed variation and tire behavior.
- Runge-Kutta ODE simulations must be solved sequentially, limiting computational speed; converting these solutions to transformation matrices enables parallel processing.
- Even without a GPU, converting ODE solutions to matrix operations yielded a 50-fold speed increase on a standard multi-core CPU; GPU acceleration can yield millions-fold improvement.
- The 4-second rule from the Highway Design Guide governs both road geometry standards and autonomous vehicle sensor range requirements (approximately 100 meters at highway speed).
- Steering angle limits for production vehicles are largely constrained by practical turning radius requirements tied to standard parking lot dimensions.
- The mathematical framework underlying vehicle simulation—matrix multiplication and transformation—is the same foundation used in video game rendering engines, GPU hardware design, and AI model training.
- NVIDIA's dominance as the most valuable company by market capitalization is directly tied to its leadership in GPU hardware optimized for matrix multiplication.

## Topic 1: Forward Reachability Tree and Vehicle Dynamics Library

The Vehicle Dynamics Class library serves as the central codebase for all vehicle simulations covered in the course. It is organized into model-specific subfolders covering an engine model, point mass model, kinematic bicycle model, and bicycle model variations (2-DOF and 5-DOF), as well as shared utilities applicable across all models. The library is installed automatically when students run their course code sets (e.g., the 2026 fall code set), and updates are released periodically.

The Forward Reachability Tree is one of the key shared utilities. It simulates a vehicle starting at the origin and computes all possible trajectories the vehicle can reach by holding a constant steering input across a defined range of road wheel angles. For a 2013 Prius example, Sean calculated a steering limit of approximately 27 degrees based on a curb-to-curb turning diameter of 34.2 feet (approximately 10.4 meters), yielding a turning radius of roughly 5.2 meters and a wheelbase of 2,700 mm. The tree was demonstrated running from 0 to 25 degrees in 2-degree increments, and later from -28 to +28 degrees.

The 2-DOF and 5-DOF bicycle model distinction was clarified: the additional three degrees of freedom in the 5-DOF model account for longitudinal speed variation and individual tire rotation, enabling simulation of brake lockup, skidding, and friction-aware driving. Simulation time steps were specified as 100 Hz for chassis dynamics and 1,000 Hz for tire behavior, with 10,000+ Hz reserved for powertrain and combustion event control.

## Topic 2: Transformation Matrices and Computational Efficiency

A central theme of the lecture was the conversion of ODE-based trajectory solutions into matrix transformation operations. Sean explained that Runge-Kutta simulations are inherently sequential—each time step depends on the previous one—making it impossible to jump directly to a future state without computing all intermediate steps. This sequential dependency limits processing speed.

By converting each point-to-point trajectory segment into a transformation matrix (combining rotation and translation operations as introduced in a prior coordinate transformation lecture), the vehicle's trajectory can be reconstructed by a single matrix multiplication applied to the initial condition. This eliminates the need to re-solve the ODE for every new vehicle position or orientation. Instead, the pre-calculated transformation matrices can be stored and reused, with new initial positions and headings incorporated by pre-multiplying an additional transformation matrix.

Timing results demonstrated on Sean's laptop (no GPU, approximately 12 CPU cores) showed that the Runge-Kutta approach required approximately 4 milliseconds per tree calculation, while the matrix-based approach reduced this to approximately 0.08 milliseconds—a 50-fold speed improvement. Sean noted that for practical automation applications (UAVs, high-performance vehicles), 10,000 to 100,000 simulations per second are typically required, making GPU acceleration essential. A GPU with millions of parallel sub-processors can perform the same matrix operations simultaneously rather than sequentially, yielding potential million-fold speed improvements.

The trade-off identified is memory versus speed: storing large numbers of transformation matrices requires significant memory, but enables extremely fast trajectory prediction without re-solving differential equations.

## Topic 3: Connection to AI, GPU Computing, and Broader Engineering Trends

Sean drew explicit connections between the vehicle simulation mathematics and the broader landscape of modern computing and artificial intelligence. The transformation matrices used to represent vehicle trajectory solutions are mathematically analogous to the weight matrices in neural networks. Training an AI model is equivalent to finding the transformation matrices that best map inputs to outputs for an underlying differential equation system. Once trained, the model's parameters (weights) are saved and inference is performed through fast matrix multiplication—exactly the same computational pattern as the vehicle trajectory prediction described earlier.

The three factors governing input-output mapping for differential equations—frequency, initial conditions, and amplitude—directly inform what constitutes high-quality AI training data. The swept sine frequency response method, introduced in a prior session, was cited as a principled approach to characterizing these relationships.

Sean connected this mathematical foundation to industry trends: MATLAB (Matrix Laboratory) was originally developed to solve differential equations for nuclear weapons design in New Mexico; Python was motivated by MATLAB; video game rendering engines adopted the same matrix framework; NVIDIA built GPU hardware optimized for matrix multiplication to serve the gaming industry; and that same hardware now powers modern AI. NVIDIA's position as the highest market capitalization company was cited as a direct consequence of its leadership in matrix multiplication hardware.

The 4-second rule from the Highway Design Guide (MUTC Design Guide) was introduced as a regulatory standard requiring that any 10 cm × 10 cm × 10 cm object on a high-speed roadway be visible at least 4 seconds ahead at operating speed. At 25 meters per second (approximately 55 mph), this corresponds to a 100-meter sensor range—at the limit of most LiDAR sensors. This rule governs both road geometry design (curvature and grade change limits) and autonomous vehicle sensor specifications, with cameras identified as the only sensors currently capable of reliably exceeding that range with sufficient angular resolution.

## Actionable Next Steps / Assignments

- Upcoming homework assignments will incorporate the Forward Reachability Tree and bicycle model utilities demonstrated in this session; students should ensure their course code sets are up to date to access the relevant library functions automatically upon installation.
- Beginning next week, one class session per week will be dedicated to simulation work in MATLAB, with increasing focus on vehicle automation and control.
- Next week's topics will cover vehicle automation, starting with steering control, including simplified path-following and trajectory-following methods, PID control basics, and analysis of control failure modes using the bicycle model.

## Supplemental Resources

NA

Attendees: (withheld)