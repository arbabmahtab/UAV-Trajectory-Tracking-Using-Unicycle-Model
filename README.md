# UAV Trajectory Tracking Using Unicycle Model

## Overview

This repository presents a MATLAB-based simulation of UAV trajectory tracking using a Unicycle Kinematic Model and a Proportional-Derivative (PD) controller.

The simulation implements a four-phase trajectory consisting of straight-line motion and circular turning segments.

## Methodology

- Unicycle kinematic model
- Closed-loop trajectory tracking
- PD controller
- Lateral acceleration-based heading control
- Numerical integration using MATLAB ODE45

## Project Structure

```text
UAV-Trajectory-Tracking-Using-Unicycle-Model/
│
├── 01_Main_Simulation/
│   └── main_simulation.m
│
├── 02_System_Model/
│   └── Unicycle_ODE.m
│
├── 03_Trajectory_Parameters/
│   └── Trajectory_Parameter.m
│
├── 04_Results/
│   └── Trajectory_Plot.png
│
├── 05_Documentation/
│   └── Mathematical_Model.pdf
│
└── README.md
```

## Requirements

- MATLAB
- MATLAB ODE45 solver

## How to Run

1. Clone or download this repository.
2. Open MATLAB.
3. Add the project folders to the MATLAB path.
4. Navigate to `01_Main_Simulation`.
5. Run `main_simulation.m`.

## Controller Parameters

| Parameter | Value |
|---|---:|
| Forward velocity (V) | 10 m/s |
| Proportional gain (Kp) | 4 |
| Derivative gain (Kd) | 4 |
| Transit radius (R_T) | 20 m |
| Loiter radius (R_L) | 30 m |
| Simulation time | 40 s |

## Author

Arbab Mahtab

## License

This project is available for academic and research purposes.
