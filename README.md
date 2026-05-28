# Simulating the Ramsey-Cass-Koopmans Model Using MATLAB and Simulink

[![View Simulating the Ramsey-Cass-Koopmans Model Using MATLAB and Simulink on File Exchange](readme/matlab-file-exchange.svg)](https://www.mathworks.com/matlabcentral/fileexchange/59422-simulating-the-ramsey-cass-koopmans-model)
[![Open in MATLAB Online](readme/open-in-matlab-online.svg)](https://matlab.mathworks.com/open/github/v1?repo=mathworks/simulating-the-ramsey-cass-koopmans-model-using-matlab-and-simulink&project=RCK.prj&file=tbx/rck/createRCKModel.m)
[![Ramsey-Cass-Koopmans Actions](https://github.com/mathworks/simulating-the-ramsey-cass-koopmans-model-using-matlab-and-simulink/actions/workflows/rck-ci.yml/badge.svg)](https://github.com/mathworks/simulating-the-ramsey-cass-koopmans-model-using-matlab-and-simulink/actions/workflows/rck-ci.yml)

Many economic and financial models, such as those for resource allocation or optimal growth, involve systems of differential equations with no explicit analytical solution. Solving these systems numerically and visualizing results are important tasks for economists and other financial analysts.

Using the fundamental Ramsey-Cass-Koopmans (RCK) model as an example, this code, along with the corresponding [technical article](https://uk.mathworks.com/company/newsletters/articles/simulating-the-ramsey-cass-koopmans-model-using-matlab-and-simulink.html), describes two workflows for creating, simulating, and visualizing a system of ordinary differential equations (ODEs). One approach is based on MATLAB&reg;, the other on Simulink&reg;. The MATLAB approach uses programming techniques familiar to financial professionals who work in a technical computing environment. The Simulink approach offers a visual modeling environment and graphical representation of the system.

![](readme/PhasePlane.png)

## Installation and Getting Started
The examples are provided as a [MATLAB toolbox](https://www.mathworks.com/help/matlab/matlab_prog/create-and-share-custom-matlab-toolboxes.html).
1. Download the toolbox installer (the `RCK.mltbx` file) from the `Releases` section on GitHub.
2. Double-click on the `RCK.mltbx` file to install the toolbox.
3. Open the main script: `>> edit createRCKModel`
4. The example files are the live scripts within the project.
   - `createRCKModel`: This example shows how to define and solve the Ramsey-Cass-Koopmans model using MATLAB.
   - `createRCKModelTimeElim`: This example shows how to define and solve the Ramsey-Cass-Koopmans model using MATLAB and the time elimination method to solve the system of ODEs.
   - `defineRCMParams`: This example contains the parameter definitions used in the Ramsey-Cass-Koopmans model. The parameters are stored in a structure for later reuse.
   - `parallelRCKMATLAB`: This example shows how to simulate the MATLAB version of the Ramsey-Cass-Koopmans model using parallel computing constructs to speed up the simulation process.
   - `parallelRCKSimulink`: This example shows how to simulate the Simulink version of the Ramsey-Cass-Koopmans model using parallel computing constructs to speed up the simulation process.
   - `plotPhasePortrait`: This example shows how to visualize the 2D phase plane corresponding to the system of ODEs defined by the Ramsey-Cass-Koopmans model.
   - `plotRCKSimulink`: This example shows how to simulate the Simulink version of the Ramsey-Cass-Koopmans model.

### [MathWorks&reg;](https://www.mathworks.com) Product Requirements

This example requires MATLAB R2025a or a later release.
- [MATLAB&reg;](https://www.mathworks.com/products/matlab.html)
- [Simulink&reg;](https://www.mathworks.com/products/simulink.html)
- [Parallel Computing Toolbox&trade;](https://www.mathworks.com/products/parallel-computing.html)

## License
The licenses for this entry are available in the [license.txt](license.txt) and [license_ds2nfu.txt](license_ds2nfu.txt) files in this GitHub repository.

Copyright 2016-2026 The MathWorks, Inc.

## Community Support
[MATLAB Central](https://www.mathworks.com/matlabcentral)
