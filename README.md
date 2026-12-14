# Simulating the Ramsey-Cass-Koopmans Model Using MATLAB and Simulink

[![View Simulating the Ramsey-Cass-Koopmans Model Using MATLAB and Simulink on File Exchange](readme/matlab-file-exchange.svg)](https://www.mathworks.com/matlabcentral/fileexchange/59422-simulating-the-ramsey-cass-koopmans-model)
[![Open in MATLAB Online](readme/open-in-matlab-online.svg)](https://matlab.mathworks.com/open/github/v1?repo=mathworks/simulating-the-ramsey-cass-koopmans-model-using-matlab-and-simulink&project=matlab.toml&file=tbx/rck/createRCKModel.m)
[![Ramsey-Cass-Koopmans Actions](https://github.com/mathworks/simulating-the-ramsey-cass-koopmans-model-using-matlab-and-simulink/actions/workflows/rck-ci.yml/badge.svg)](https://github.com/mathworks/simulating-the-ramsey-cass-koopmans-model-using-matlab-and-simulink/actions/workflows/rck-ci.yml)

Many economic and financial models, such as those for resource allocation or optimal growth, involve systems of differential equations with no explicit analytical solution. Solving these systems numerically and visualizing results are important tasks for economists and other financial analysts.

Using the fundamental Ramsey-Cass-Koopmans (RCK) model as an example, this code, along with the corresponding [technical article](https://uk.mathworks.com/company/newsletters/articles/simulating-the-ramsey-cass-koopmans-model-using-matlab-and-simulink.html), describes two workflows for creating, simulating, and visualizing a system of ordinary differential equations (ODEs). One approach is based on MATLAB&reg;, the other on Simulink&reg;. The MATLAB approach uses programming techniques familiar to financial professionals who work in a technical computing environment. The Simulink approach offers a visual modeling environment and graphical representation of the system.

![](readme/PhasePlane.png)

## Installation and Getting Started

### Install the Released Toolbox

The installed toolbox requires MATLAB R2025a or a later release.
The examples are provided as a [MATLAB toolbox](https://www.mathworks.com/help/matlab/matlab_prog/create-and-share-custom-matlab-toolboxes.html).

1. Download the latest [`Ramsey_Cass_Koopmans.mltbx`](https://github.com/mathworks/simulating-the-ramsey-cass-koopmans-model-using-matlab-and-simulink/releases/latest/download/Ramsey_Cass_Koopmans.mltbx), or choose an earlier version from [Releases](https://github.com/mathworks/simulating-the-ramsey-cass-koopmans-model-using-matlab-and-simulink/releases).
2. Double-click the downloaded toolbox installer to install it in MATLAB.
3. Verify the installation by entering `ver rck` at the MATLAB command line.
4. Open the main example with `edit createRCKModel`, then click **Run** in the MATLAB Editor.

### Open or Build the Source Project

The TOML source project and build workflow require MATLAB R2026b or later.

1. Clone this repository, or select **Code > Download ZIP** on GitHub and extract the archive.
2. Set the MATLAB current folder to the repository root and enter `openProject("matlab.toml")`. The project configures the MATLAB path.
3. Open the main example with `edit createRCKModel`, then click **Run**.
4. To validate the project, run `buildtool check` from the repository root.
5. To run checks and tests, export the example PDF, and package the toolbox, run `buildtool package`. The installer is written to `releases/Ramsey_Cass_Koopmans.mltbx`.

Building and testing also require [MATLAB Test](https://www.mathworks.com/products/matlab-test.html) for impacted-test selection. Test results and coverage reports are written to `.buildtool/test-results.xml` and `.buildtool/coverage.xml`.

### Examples

- `createRCKModel`: Define and solve the RCK model using MATLAB.
- `createRCKModelTimeElim`: Solve the model using time elimination.
- `defineRCKParams`: Define the reusable model parameters.
- `parallelRCKMATLAB`: Simulate the MATLAB model using parallel computing.
- `parallelRCKSimulink`: Simulate the Simulink model using parallel computing.
- `plotPhasePortrait`: Visualize the model's 2D phase plane.
- `plotRCKSimulink`: Simulate and visualize the Simulink model.

### [MathWorks&reg;](https://www.mathworks.com) Product Requirements

The installed toolbox requires MATLAB R2025a or later; opening and building the source project requires R2026b or later.

- [MATLAB&reg;](https://www.mathworks.com/products/matlab.html)
- [Simulink&reg;](https://www.mathworks.com/products/simulink.html)
- [Parallel Computing Toolbox&trade;](https://www.mathworks.com/products/parallel-computing.html)

## License
The licenses for this entry are available in the [license.txt](license.txt) and [license_ds2nfu.txt](license_ds2nfu.txt) files in this GitHub repository.

Copyright 2016-2026 The MathWorks, Inc.

## Community Support
[MATLAB Central](https://www.mathworks.com/matlabcentral)
