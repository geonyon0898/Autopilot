# AAE4006 fixed-wing flight simulation

MATLAB and Simulink lab materials for aircraft geometry, attitude visualization, and autopilot design. The report covers coordinate transformations, forces and moments, trim, and simulated autopilot response.

![Lab 1 fixed-wing aircraft geometry shown in East, North, and up coordinates](docs/aircraft-geometry.png)

## Run the geometry and coordinate exercises

From the repository root in MATLAB, run the standalone Lab 1 drawing:

```matlab
addpath('matlab')
labone
```

To try the coordinate model, open the file that matches your Simulink release and select **Run**. Keep `matlab/` on the MATLAB path so the model can call `drawAircraft`.

| Simulink release | Model |
| --- | --- |
| R2025b | [Coordinate_Systems_2020a.slx](models/Coordinate_Systems_2020a.slx) |
| R2024b | [Coordinate_Systems_2020a.slx](models/releases/R2024b/Coordinate_Systems_2020a.slx) |

The two versions share a model name. Close one before opening the other. Use the North, East, and Down sliders to translate the mesh, and the roll, pitch, and yaw sliders to rotate it. The angle sliders convert degrees to radians. The renderer transforms the forward–right–down body mesh into North–East–Down using yaw, pitch, and roll, then displays East, North, and `-Down`.

## Autopilot model and report

[Simu_Autopilot_2020a.slx](models/Simu_Autopilot_2020a.slx) was saved in R2020a. Inspect its block diagram in Simulink. Running it requires the AAE4006 course support files. Its initialization callback adds `../parameters/` relative to MATLAB’s current folder and calls `aircraft_parameters`, `simulation_parameters`, `wind_parameters`, and `compute_autopilot_gains`. The blocks also call `autopilot`, `aircraft_dynamics`, `forces_moments`, and `plotmavstatevariables`.

The [lab report](docs/AAE4006-lab-report.pdf) shows the original Simulink results, including the trim condition and autopilot response plots. The public PDF omits the cover page with student details. The models retain their original diagrams with author metadata removed. Generated `.slxc` caches are excluded from version control.

## Additional MATLAB exercise

Run [`aae4006.m`](matlab/aae4006.m) for the supplied 2D point-obstacle planning exercise. The example greedily accepts steps that approach the goal and clear the point obstacles. When the search stalls, it still appends the goal. With the supplied points, that final segment comes within about 0.18 coordinate units of an obstacle, below the configured clearance of 0.50.
