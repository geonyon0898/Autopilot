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

The autopilot model was saved in R2020a. Use MATLAB and Simulink R2025b for the full workflow because the editable trim model was saved in that release. [Autopilot model](models/Simu_Autopilot_2020a.slx) · [Trim model](models/uavsim_trim.slx)

Start from the repository root in MATLAB:

```matlab
addpath(fullfile(pwd, 'matlab'))
cd('models')
open_system('Simu_Autopilot_2020a')
```

Select **Run** in Simulink. Keep `models/` as the current folder so the model can find the trim model and the course scripts’ `../parameters/` and `../tools/` paths resolve. Initialization computes the trim state and control inputs before calculating the autopilot gains.

The controller, rigid-body dynamics, force and moment equations, trim helper, and state plotter are in `matlab/`. The initialization scripts are in `parameters/`, and the quaternion helper is in `tools/`. [MATLAB functions](matlab/) · [Parameters](parameters/) · [Tools](tools/)

The MATLAB sources and model references have been checked statically. End-to-end execution in Simulink R2025b remains unverified.

The [lab report](docs/AAE4006-lab-report.pdf) shows the original Simulink results, including the trim condition and autopilot response plots. The public PDF omits the cover page with student details. The models retain their original diagrams with author metadata removed. Generated `.slxc` caches are excluded from version control.

## Additional MATLAB exercise

Run [`aae4006.m`](matlab/aae4006.m) for the supplied 2D point-obstacle planning exercise. The example greedily accepts steps that approach the goal and clear the point obstacles. When the search stalls, it still appends the goal. With the supplied points, that final segment comes within about 0.18 coordinate units of an obstacle, below the configured clearance of 0.50.
