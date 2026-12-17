# Aligning Moment

Meeting summary

## Overview

This lecture, delivered remotely by Sean, covered advanced vehicle dynamics topics including aligning torque and camber effects on vehicle stability, rolling resistance, tire blowout analysis, and an introduction to tire modeling methods. The session combined theoretical explanations with real-world video examples, racing case studies, and interactive Q&A to illustrate how tire behavior influences vehicle safety and performance.

### Key Concepts or Theories

- Aligning Moment (Torque): The self-correcting or destabilizing rotational force generated at the tire contact patch, which governs steering stability in both forward and reverse driving conditions.
- Camber Thrust: The lateral force produced by angling a tire, which is the primary steering mechanism in motorcycles and a secondary contributor in passenger vehicles.
- Death Wobble: A dangerous oscillation in vehicle steering caused by worn or incorrectly modified suspension components interacting with aligning moment dynamics.
- Rolling Resistance: Energy lost due to tire deformation during rolling, which increases nonlinearly with speed and can lead to catastrophic tire failure.
- Fourth Power Law: A relationship describing how road damage scales with the fourth power of axle load, explaining why heavy trucks cause disproportionately more road damage than passenger vehicles.
- Tire Modeling Methods: Three approaches — approximation (empirical tables), similarity (graph matching), and physics-based (formula representation) — used to predict tire force behavior.
- Critical Velocity: The speed at which a tire's standing wave resonance becomes self-sustaining, leading to rapid heat buildup and potential blowout.

### Important Questions Raised

- How does the sign of the aligning moment change when a vehicle moves in reverse, and why does this cause spontaneous steering?
- What is the relationship between camber thrust and a tire's tendency to climb out of or fall into road ruts, and how does this differ between radial and bias ply tires?
- Does critical velocity increase or decrease with tire inflation pressure?
- Which tire is most likely to blow out on a racing vehicle during a high-speed turn, and why?
- What should a driver do — and avoid doing — when a tire blows out at racing speeds?

## Key Takeaways and Summary of Learning Objectives

- The aligning moment is negative (stabilizing) under normal driving slip angles but becomes positive (destabilizing) at very high slip angles or when driving in reverse.
- Camber thrust is the dominant force-generating mechanism in motorcycles (80–90%), while in passenger vehicles it contributes only 10–20% of cornering force.
- Death wobble is caused by an interaction between vertical suspension compliance and lateral steering spring behavior, often triggered by worn bushings or incorrectly lifted suspensions.
- Rolling resistance increases nonlinearly with speed; at critical velocity, tire deformation becomes self-sustaining and can lead to blowout.
- Underinflated tires reach their critical velocity at significantly lower speeds, making correct tire pressure essential for safety.
- The fourth power law means a truck axle at 22,000 lbs causes approximately 10,000 times more road damage than a typical passenger vehicle axle at 2,000 lbs.
- Three tire modeling methods — approximation, similarity, and physics-based — each have different frequency ranges and applications, from basic vehicle handling to detailed noise and wear prediction.
- In racing, outside rear tires experience the highest loads due to combined cornering, aerodynamic downforce, and weight transfer, making them most susceptible to blowout.

## Topic 1: Aligning Moment, Steering Stability, and Death Wobble

The aligning moment is the rotational force at the tire contact patch that influences whether a vehicle's steering self-corrects or self-amplifies. Under normal driving conditions and moderate slip angles (typically up to 10–15 degrees, near peak tire force), the aligning moment is negative relative to the steering direction, meaning it acts as a restoring force that pushes the tire back toward straight-line travel. However, at very high slip angles, the center of contact force moves in front of the steering axis, causing the aligning moment to become positive and destabilizing — the tire will steer itself further into the turn until it locks.

This phenomenon is illustrated by the behavior of a big wheel toy, where initiating a sharp turn causes the front wheel to lock in that direction due to the aligning moment shifting to the front of the kingpin axis. The same effect occurs in reverse driving: the aligning moment that is correctly stabilizing in the forward direction becomes destabilizing in reverse, causing vehicles to spontaneously steer and spin into donuts when throttle is applied in reverse on loose surfaces.

Bicycles exhibit a natural positive caster angle — the steering axis is inclined forward — which generates a small, stabilizing aligning moment during forward travel. In reverse, this same geometry produces a destabilizing moment, causing the bicycle to steer further rather than self-correct.

Shopping cart wheel oscillation is another manifestation of this principle. The aligning moment acts as a spring in a mass-spring-damper system. At higher speeds, insufficient damping from tire sliding allows the wheel to overshoot its neutral position and oscillate continuously, a behavior that also appears in vehicles with worn or incorrectly modified suspensions as "death wobble." Death wobble involves an energy transfer between vertical suspension spring behavior and lateral steering spring behavior, creating a self-sustaining oscillation that can only be stopped by bringing the vehicle to a complete halt. This issue has been historically associated with early Ford models and remains common in certain Jeep configurations.

### Relevant Q&A

Question: "What causes death wobble, and how can it be resolved?"

Answer: Death wobble results from an interaction between vertical suspension compliance and lateral steering spring dynamics, often triggered by loose bushings or incorrectly lifted suspensions. Sean noted that his father resolved the issue on a 1940 Ford by replacing the entire front suspension with a modern system from a different vehicle.

## Topic 2: Camber Thrust and Tire-Road Interaction

Camber thrust is the lateral force generated by tilting a tire relative to the vertical. Like cornering stiffness, camber thrust is approximately linear: the side force equals the camber stiffness coefficient multiplied by the camber angle. This predictable relationship is the primary steering mechanism for motorcycles, where 80–90% of cornering force comes from leaning the vehicle rather than from steering input. Sean described an autonomous motorcycle developed during his graduate research that steered entirely by shifting a counterweight to induce lean angle, with the steering left free — demonstrating how minimal the steering contribution is on a motorcycle.

On passenger vehicles, camber thrust contributes only 10–20% of total cornering force, with the majority coming from tire slip (twisting). However, camber thrust becomes significant when analyzing tire behavior on rutted roads. The force pushing a tire into a rut is approximately equal to the vehicle weight multiplied by the rut angle (W × γ for small angles). If the camber stiffness coefficient exceeds this value, the tire will climb out of the rut; if it is lower, the tire will remain in the rut. Bias ply tires, which have higher camber stiffness, tend to climb out of ruts more aggressively than radial tires, which tend to track ruts. This explains the "tire squirm" behavior associated with bias ply tires on rutted roads.

The fourth power law was also discussed in the context of road rutting patterns. Road damage scales with the fourth power of axle load, meaning that distributing weight across more axles dramatically reduces damage. Halving the load per axle reduces damage by a factor of 16 (2⁴). This is why heavy trucks use multiple axles, including pneumatically deployed drop axles, and why a single truck axle at 22,000 lbs is equivalent in road damage to approximately 10,000 passenger vehicle axles at 2,000 lbs each.

### Relevant Q&A

Question: "How do you determine whether a tire will climb out of or fall into a rut?"

Answer: Compare the camber thrust (camber stiffness coefficient × camber angle) against the gravitational force component pushing the tire into the rut (W × sin γ ≈ W × γ for small angles). If camber thrust exceeds the gravitational component, the tire climbs out; otherwise, it stays in the rut.

## Topic 3: Rolling Resistance and Critical Velocity

Rolling resistance arises from the energy lost as a tire deforms at the contact patch during rolling. This energy dissipation is independent of road friction and is present in all pneumatic tires. As vehicle speed increases, the deformation pattern behind the contact patch can travel around the tire circumference and create standing waves. At the tire's critical velocity — approximately 120–140 mph for standard tires — these standing waves become self-sustaining, causing rolling resistance to increase nonlinearly toward very high values, generating excessive heat and risking catastrophic tire failure.

Tire inflation pressure directly affects critical velocity: overinflation increases stiffness and raises critical velocity, while underinflation reduces stiffness and lowers critical velocity, potentially causing a normally rated tire to reach its resonance threshold at speeds as low as 90–100 mph. Racing tires have higher critical velocities than standard tires but must still be matched to the specific racing conditions.

The coast-down test is a standard method for measuring rolling resistance, where a tire is spun to high speed and the deceleration time is measured. Sean highlighted a flawed example in which different rim configurations were used for comparison tires, invalidating the results — illustrating the importance of controlled experimental conditions in engineering analysis.

High-performance vehicles running at very high speeds (e.g., ~200 mph at Daytona) experience tire loads far exceeding static vehicle weight. At Daytona's 32-degree banked turns, aerodynamic downforce (~5,000 lbs for Indy cars, ~2,000 lbs for NASCAR) and cornering forces combine so that the outside rear tire can carry up to 4.5 times the vehicle's static weight, with the load difference between inside and outside tires exceeding the vehicle's own weight. To manage this, NASCAR teams run different tire designs and pressures on inside versus outside tires, with outside rear tires inflated 3–4 PSI higher than inside tires.

### Relevant Q&A

Question: "Does critical velocity increase or decrease with inflation pressure?"

Answer: Critical velocity increases with higher inflation pressure because the stiffer tire resists deformation. Underinflated tires reach critical velocity at lower speeds, increasing blowout risk.

## Topic 4: Tire Blowout Analysis — Racing Case Study

A video case study of a racing tire blowout was analyzed interactively. The class identified the blown tire as the outside rear tire, consistent with the physics of high-speed cornering: the outside tire carries the greatest combined load from cornering weight transfer, aerodynamic downforce, and vehicle weight. At Daytona-type speeds, the outside rear tire can experience loads 4.5 times the vehicle's static weight, with aerodynamics and cornering each contributing approximately 40% of total tire load.

The most probable cause of the blowout was tire overloading rather than a puncture. The driver's correct response was to steer against the direction of the swerve, which helps counteract the yaw moment created by the loss of force on the blown tire and keeps the remaining tires more balanced. However, the driver incorrectly maintained grip on the steering wheel during the collision. At racing speeds, the abrupt forces transmitted through the steering wheel during a wall impact are sufficient to break the driver's hands or wrists, leaving them unable to exit the vehicle in an emergency. The correct protocol is to release the steering wheel before impact.

Modern racing vehicles increasingly incorporate aerodynamic flaps that deploy during a spin to redistribute downforce and prevent the car from becoming airborne.

### Relevant Q&A

Question (NameRedacted01): "Why are you supposed to let go of the steering wheel before hitting a wall?"

Answer (Sean): At racing speeds, the impact force transmitted through the steering wheel is large enough to break the driver's hands and wrists. Releasing the wheel prevents this injury, ensuring the driver retains the ability to exit the vehicle after a crash.

## Topic 5: Introduction to Tire Modeling Methods

Sean introduced the framework for predicting tire force behavior using mathematical models, which will be covered in detail in subsequent lectures. Three primary methods were outlined:

1. Approximation Method (Empirical/Table-Based): Uses measured tire data organized into tables or curves. Associated with the work of Pachenko (also referred to as Pachanka in the transcript), this approach is practical for interpolating known tire behavior but requires extensive experimental data.

2. Similarity Method: Matches the shape of one tire's force curves to another using scaling relationships. Based on the work of Millikan and Millikan, this method allows engineers to estimate the behavior of an untested tire by referencing a known tire's characteristics.

3. Physics-Based Method (Brush/Lou Gray Model): Derives tire forces from first principles of contact mechanics. Also originally developed by Pachenko and later refined by three European universities whose initials spell "Lou Gray," this approach — known as the Lou Gray model — is now the industry standard for vehicle handling simulation. It can predict tire behavior on new road surfaces without additional tire experiments.

Tire measurement machines (MTS machines) used to generate input data for these models cost approximately $10 million, and individual tire tests cost around $50,000 per tire. The frequency range each model can capture determines its application: linear models are valid up to ~2 Hz (basic handling), brush models up to ~80 Hz (vertical resonance), and FEA models up to ~150 Hz (noise, rolling resistance, and tire wear). Bridgestone Firestone uses Pachenko-type models for vehicle handling analysis and FEA models for tire construction and design.

The lecture concluded with a preview that upcoming sessions will cover the Magic Tire model, the Millikan and Millikan similarity model, and the Lou Gray model, with accompanying code to be provided so that students' vehicle dynamic simulations will approach professional-level software accuracy.

### Relevant Q&A

Question: "What is the difference between the Pachanka approximation model and the Pachanka physics-based model?"

Answer: Both were developed by the same researcher (Pachenko), but the approximation model fits empirical data to mathematical curves, while the physics-based model derives tire forces from contact mechanics principles. The physics-based approach was later extended by three European universities into the Lou Gray model, which is the current industry standard.

## Actionable Next Steps / Assignments

- Attend Friday's session, which will focus on reviewing homework codes shared previously.
- Review the scripts provided before attempting the homework assignments, as several homework tasks require running prerequisite scripts first.
- Contact Sean directly if any bugs or roadblocks are encountered with the homework code.
- Review the tire modeling introduction covered at the end of this lecture in preparation for the next session, which will begin with the Magic Tire model, the Millikan and Millikan similarity model, and the Lou Gray model.

## Supplemental Resources

- CarSim simulation software: Referenced as the most advanced publicly available vehicle simulation tool; used to demonstrate the effect of zero caster angle on steering stability and vehicle spinout.
- Adult-sized tricycle video: Sean referenced an online video demonstrating catastrophically oversteer adult tricycles as a potential outdoor experimentation activity for the class. Students were directed to find the link shared by Sean.
- Bridgestone Firestone tire modeling diagram: A diagram shared by Bridgestone Firestone illustrating the different tire models used across vehicle handling and tire construction applications was shown during the lecture.
- Former student tire deformation video (Ford Focus snow tire): A high-speed video from a former student showing tire carcass shimmy and deformation during low- and high-speed turns, used to illustrate standing wave and squeal noise phenomena.
- FEA tire resonance animation: A loaned FEA simulation video showing a deformation patch traveling around a tire after hitting a roller cleat, used to illustrate self-excitation and hopping behavior.

Attendees: (withheld)
