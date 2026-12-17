# HW 04 - Vehicle Parameters

Meeting summary

## Overview

This lecture focused on identifying and finding key vehicle parameters necessary for vehicle simulation assignments throughout the remainder of the semester. Sean introduced students to the practical challenges of locating accurate vehicle data, explained the significance of various physical and dynamic parameters, and demonstrated live how to search for and interpret these values using publicly available sources.

### Key Concepts or Theories

- Wheelbase: The primary length measurement used in vehicle simulations, measured from the rear axle to the front axle (typically ~2.5 meters for most passenger vehicles)
- Bounding Box: A geometric representation of the vehicle's physical perimeter used in collision avoidance and automation algorithms
- Bicycle Model: A simplified vehicle dynamics model used in simulation, where key distances A and B are measured from the center of gravity (CG) to the front and rear axles respectively
- Cornering Stiffness (C-alpha): A tire property measured in Newtons per radian, representing the lateral force generated per unit slip angle
- Cornering Coefficient: A unitless ratio of cornering stiffness to normal force, approximately 10 inverse radians for standard radial tires
- **Yaw Inertia (I_**z): Rotational inertia about the vertical axis, approximated as mass × A × B
- Center of Gravity (CG): Determined using corner weight ratios, typically following a 60/40 front-to-rear weight distribution

### Important Questions Raised

- How do we accurately determine vehicle width when definitions vary (side panels vs. including rearview mirrors)?
- How do we locate the axle positions relative to the vehicle's bounding box?
- How can inertia be estimated when manufacturer data is unavailable?
- How does the parametric distribution of vehicle properties affect the validity of algorithm testing on a single reference vehicle?
- What are the implications of using visually realistic but dynamically inaccurate simulation tools like CARLA?

## Key Takeaways and Summary of Learning Objectives

- Vehicle parameters such as wheelbase, width, mass, inertia, and cornering stiffness are essential inputs for accurate vehicle simulations.
- The wheelbase (rear axle to front axle) is the primary length dimension used in simulation; bumper-to-bumper length is used mainly for parking and collision avoidance.
- Vehicle width must be interpreted carefully, as published values may or may not include rearview mirrors.
- The hitch point position (~2 inches from the rear bumper) is a practical method for determining rear axle position relative to the bounding box.
- Mass and corner weights are the easiest and most accurate parameters to obtain; inertia is the hardest.
- Yaw inertia (I_z) can be approximated as M × A × B when manufacturer data is unavailable.
- Cornering stiffness can be estimated by multiplying the normal force on an axle by the cornering coefficient (~10 inverse radians for standard radial tires).
- Visually realistic simulations are not necessarily more accurate; students should be critical of simulation tools like CARLA that use simple kinematic models beneath polished graphics.
- Vehicles from 2013 onward broadcast bounding box data to state DOTs, which is increasingly relevant for automation algorithms.

## Topic 1: Vehicle Dimensions and Physical Parameters

Understanding vehicle geometry is foundational to building accurate simulations. Sean emphasized that while some dimensions seem straightforward, locating precise values can be surprisingly difficult even with the vehicle physically present.

### Wheelbase and Length

The wheelbase — the distance from the rear axle to the front axle — is the primary length parameter used in vehicle dynamics simulations. For most passenger vehicles, this is approximately 2.5 meters. For reference, a Prius 5 has a wheelbase of approximately 2.7 meters. The bumper-to-bumper length is rarely used in dynamics but is critical for parking simulations and collision avoidance. A general rule of thumb is that there is roughly one meter of overhang on each end of the vehicle, with the rear overhang typically being greater than the front.

### Vehicle Width

Width is one of the most sensitive parameters, particularly for lane-keeping and guidance applications. Published width values may or may not include rearview mirrors, making it essential to verify against a CAD drawing or build sheet. For context, a standard U.S. federal highway lane is 12 feet wide, with 10-foot lanes permitted in construction zones. Full-size cars are approximately 6 to 6.5 feet wide, while larger trucks and SUVs can approach or exceed 7 feet. A standard U.S. parking space is 9 feet wide and 18 feet long.

### Bounding Box and Axle Position

The bounding box defines the vehicle's perimeter for use in collision avoidance and automation systems. A practical method for determining the rear axle position relative to the rear bumper is to look up the hitch point location, which is typically about 2 inches outward from the rear bumper. For a 2013 Prius, the distance from the center of the rear wheels to the rear bumper is approximately 34 to 35 inches. Once the rear overhang is known, the front bumper position can be calculated by adding the full vehicle length.

### Sources for Dimension Data

- Build sheet: The most accurate source; provided at vehicle purchase and details exact specifications.
- NHTSA VIN lookup: Entering a vehicle's VIN at the NHTSA website retrieves official specifications.
- Wikipedia and manufacturer websites: Useful secondary sources for standard dimension data.
- Hitch point specifications: A practical indirect method for determining axle-to-bumper distances.

### Relevant Q&A

Question: Can you see the screen as Sean navigates different sources?

Answer: (NameRedacted01) confirmed that the screen sharing was visible to all participants.

## Topic 2: Vehicle Mass, Center of Gravity, and Inertia

Mass-related parameters are among the most important for dynamic simulations. Sean explained how to find and use these values effectively.

### Mass and Center of Gravity

Vehicle curb weight is the easiest and most accurate parameter to obtain. Manufacturer websites and Google searches readily provide total curb weight as well as front and rear axle weight distributions. The standard weight distribution for most passenger vehicles is approximately 60% front and 40% rear, reflecting the fact that the driver's head position is roughly 60% toward the front of the vehicle relative to the rear axle. The CG location along the vehicle's longitudinal axis can be calculated by multiplying the front axle weight ratio by the wheelbase.

### Yaw Inertia (I_z)

Yaw inertia is the rotational inertia about the vehicle's vertical (Z) axis and is required for dynamic simulations. It is measured in kilogram-meters squared (kg·m²). NHTSA collected and published this data for approximately 15 years, so it may be findable for some vehicles. For a typical passenger vehicle, the value is approximately 2,000 kg·m². When manufacturer data is unavailable, a reliable approximation is:

**I_**z ≈ M × A × B

where M is the vehicle mass, A is the distance from the CG to the front axle, and B is the distance from the CG to the rear axle. This relationship was developed through research by Sean and Chris Gerdes under NCHRP and reflects the observation that well-iterated production vehicles naturally converge toward this ratio. Vehicles that deviate significantly from this ratio can exhibit undesirable suspension coupling between the front and rear axles, leading to oscillatory behavior.

### Relevant Q&A

No specific Q&A was recorded for this topic during the session.

## Topic 3: Tire Cornering Stiffness

Cornering stiffness is a critical tire property for vehicle dynamics simulations but is difficult to find directly from public sources.

### Cornering Coefficient Approach

Rather than searching for cornering stiffness (C-alpha) directly, Sean recommended using the cornering coefficient, which is a unitless ratio of cornering stiffness to normal force. For standard radial tires, this value is approximately 10 inverse radians (roughly 9.2 based on published data). Cornering stiffness can then be estimated as:

C-alpha = Normal Force on Axle × Cornering Coefficient

For example, a 2,000 kg vehicle with equal front-rear weight distribution has approximately 10,000 Newtons on each axle. Multiplying by 10 gives a cornering stiffness of approximately 100,000 Newtons per radian per axle — a typical value for a standard passenger vehicle. Racing tires will have different cornering coefficients and should be treated separately.

### Simulation Accuracy Warning

Sean cautioned against equating visual realism with simulation accuracy. Tools like CARLA, built on the Unreal Gaming Engine, produce photorealistic outputs but rely on simple kinematic vehicle models that do not accurately represent dynamic conditions such as wet roads. Students were encouraged to prioritize model fidelity over visual presentation in their own work.

### Relevant Q&A

No specific Q&A was recorded for this topic during the session.

## Topic 4: Road Friction and Acceleration Limits

Acceleration and deceleration performance are fundamentally constrained by available road friction.

### Friction as a Performance Limit

The maximum acceleration achievable in any direction is approximately equal to the road friction coefficient multiplied by gravitational acceleration. A typical wet or poor road surface has a friction coefficient of approximately 0.6, meaning the maximum acceleration is roughly 0.6g. Exceptions include vehicles with downforce aerodynamics or high-grip racing tires, neither of which applies to most production vehicles. Sean noted that some recent production vehicles are now friction-limited all the way up to 60 mph, which will be explored further in upcoming lectures.

### Upcoming Topics

The next lecture will cover road friction modeling, stopping distance calculations, and acceleration performance (e.g., 0–60 mph), as well as how computational systems can be used to optimize these parameters.

### Relevant Q&A

No specific Q&A was recorded for this topic during the session.

## Actionable Next Steps / Assignments

- Complete the upcoming parking simulation assignment, which will require accurate vehicle dimension parameters including wheelbase, bumper-to-bumper length, width, and axle positions relative to the bounding box.
- Complete a sub-assignment within the next homework to fill in vehicle coefficients including cornering stiffness, mass, and inertia for the vehicle selected at the beginning of the semester.
- Refer back to this recorded lecture presentation when completing the parameter sub-assignment to ensure correct values are entered into the simulation.
- Use the methods demonstrated (build sheet, NHTSA VIN lookup, hitch point lookup, cornering coefficient estimation, and M×A×B inertia approximation) to populate vehicle parameters.

## Supplemental Resources

- NHTSA VIN Lookup Tool: Enter your vehicle's VIN number at the NHTSA (National Highway Transportation Safety Administration) website to retrieve official vehicle specifications including dimensions and weights.
- Vehicle Build Sheet: Provided at the time of vehicle purchase; the most accurate source of vehicle specifications. Recommended as the primary reference if available.
- CARLA Simulation Tool: An open-source autonomous driving simulation platform built on the Unreal Gaming Engine. Referenced as an example of visually realistic but dynamically simplified simulation. Available publicly for review of its underlying vehicle model code.
- Sean's Vehicle Parameter Code Set: A comprehensive parametric dataset covering approximately 1,000 vehicles including handling, dimensions, and tire characteristics. Referenced as a research resource; availability to students not explicitly confirmed during the session.
- Wikipedia: Noted as a useful secondary source for standard vehicle dimension data (e.g., wheelbase, length, width) when searching by vehicle make, model, and year.

Attendees: (withheld)