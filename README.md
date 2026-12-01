# AAE4006 fixed-wing flight simulation

MATLAB and Simulink lab covering aircraft geometry, coordinate transformations, aerodynamic forces and moments, trim, and closed-loop autopilot response. Start with the coordinate exercise to see how the aircraft mesh moves, or open the autopilot model to follow trim, control, and dynamics together.

![Lab 1 fixed-wing aircraft geometry shown in East, North, and up coordinates](docs/aircraft-geometry.png)

## Run the geometry and coordinate exercises

From the repository root in MATLAB, add the scripts to the MATLAB path and run the standalone Lab 1 drawing.

```matlab
addpath(fullfile(pwd, 'matlab'))
labone
```

For the interactive coordinate exercise, keep `matlab/` on the path, open the model saved for your Simulink release, and select **Run**. Close the first model before opening the other version because they share a model name.

| Simulink release | Coordinate model |
| --- | --- |
| R2025b | [Coordinate_Systems_2020a.slx](models/Coordinate_Systems_2020a.slx) |
| R2024b | [Coordinate_Systems_2020a.slx](models/releases/R2024b/Coordinate_Systems_2020a.slx) |

Use the North, East, and Down sliders to move the mesh and the roll, pitch, and yaw sliders to rotate it. The angle sliders convert degrees to radians. The renderer rotates the forward–right–down body mesh into North–East–Down, applies the position offset, and displays East, North, and `-Down`. [Aircraft mesh](matlab/aircraftMesh.m) · [Renderer](matlab/drawAircraft.m)

## Run the autopilot simulation

Use MATLAB and Simulink R2025b for the full workflow. The autopilot model was saved in R2020a, and the trim model was saved in R2025b. [Autopilot model](models/Simu_Autopilot_2020a.slx) · [Trim model](models/uavsim_trim.slx)

Start MATLAB in the repository root.

```matlab
addpath(fullfile(pwd, 'matlab'))
cd('models')
open_system('Simu_Autopilot_2020a')
```

Select **Run**. Keep `models/` as the current folder so the initialization callback resolves the trim model, `../parameters/`, and `../tools/`. During the run, look for the aircraft attitude view and the state plots. Compare the actual and commanded airspeed, altitude, and course traces. [State plotter](matlab/plotmavstatevariables.m)

| Stage | What to inspect |
| --- | --- |
| Initialization | Aircraft, simulation, and wind parameters. [Parameter scripts](parameters/) |
| Trim and gains | The gain script sets the trim target to 35 m/s for straight, level flight, computes the trim state and inputs, then derives the gains. It also overrides some aircraft parameters. [Gain script](parameters/compute_autopilot_gains.m) · [Trim helper](matlab/compute_trim.m) |
| Feedback control | The controller selects takeoff, climb, descent, or altitude hold and computes elevator, aileron, rudder, and throttle commands. [Controller](matlab/autopilot.m) |
| Aircraft response | The force and moment function feeds the 12-state rigid-body model. [Forces and moments](matlab/forces_moments.m) · [Aircraft dynamics](matlab/aircraft_dynamics.m) |

## Verification and lab report

Static checks have verified the MATLAB syntax, model archives, and referenced source files. A clean end-to-end Simulink R2025b run still needs verification. The report contains the original lab trim and autopilot response plots. The public PDF omits the student cover page, and the models retain their diagrams with author metadata removed. Generated `.slxc` caches are excluded from version control. [AAE4006 lab report](docs/AAE4006-lab-report.pdf)

## Additional MATLAB exercise

The supplied 2D planner accepts steps that approach the goal and clear the point obstacles. If the search stalls, it appends the goal anyway. With the supplied obstacles, the final segment comes within about 0.18 coordinate units of an obstacle, below the configured clearance of 0.50. [Point-obstacle planner](matlab/aae4006.m)
