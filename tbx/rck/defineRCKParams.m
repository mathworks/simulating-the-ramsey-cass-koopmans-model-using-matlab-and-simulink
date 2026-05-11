%[text] %[text:anchor:T_B1C65F64] # **Define the Parameters in the Ramsey-Cass-Koopmans Model**
%[text] This example contains the parameter definitions used in the Ramsey-Cass-Koopmans model. The parameters are stored in a structure for later reuse.
%[text] *Copyright 2016-2026 The MathWorks, Inc.*
%[text:tableOfContents]{"heading":"**Table of Contents**"}
%%
%[text] %[text:anchor:H_5B3E49EA] ## Capital equation parameters.
%[text] Growth rate of labor productivity $(\\phi)$.
params.phi = 0.02; 
%[text] Growth rate of labor supply, or population growth $(\\xi)$.
params.xi = 0.01; 
%[text] Decay rate of capital, or capital depreciation over time $(\\delta)$.
params.delta = 0.07;
%%
%[text] %[text:anchor:H_ABE46208] ## Consumption equation parameters.
%[text] Exponent $\\alpha$ in the Cobb-Douglas production function.
params.alpha = 0.5;
%[text] Rate at which consumption is discounted $(\\rho)$.
params.rho = 0.035;
%[text] Intertemporal elasticity of substitution $(\\theta)$.
params.theta = 0.01;
%%
%[text] %[text:anchor:H_BD8C984D] ## Initial conditions.
%[text] Initial per capita capital, or wealth $(k\_0)$.
params.k0 = 5;
%[text] Initial per capital consumption $(c\_0)$.
params.c0 = 3;
%%
%[text] %[text:anchor:H_F941D14A] ## Steady state value of $k$ obtained when $dc/dt = 0$.
%[text] This steady state value is given by: $k\_{\\text{steady}}=\\left(\\frac{\\alpha}{\\theta+\\xi+\\delta+\\rho\\phi}\\right)^{\\frac{1}{1-\\alpha}}$.
params.k_steady = (params.alpha / ...
    (params.theta+params.xi+params.delta+params.rho*params.phi)) ...
     ^ (1/(1-params.alpha));
%%
%[text] %[text:anchor:H_69554125] ## Define sample values for the $x$-axis (per-capita wealth, $k$).
%[text] We define $k\_{\\text{root}}=\\left(\\phi+\\xi+\\delta\\right)^{\\frac{1}{\\alpha-1}$.
params.k_root = (params.phi + params.xi + params.delta) ^ ...
         (1 / (params.alpha - 1));
params.nPoints = 50;
params.k_init = 0;
params.k_fine = linspace(params.k_init, params.k_root, params.nPoints);
%%
%[text] %[text:anchor:H_5726D123] ## Compute the steady-state curve $c = c^\\star(k)$ obtained when $dk/dt = 0$.
%[text] This curve is given by $c^\\star(k)=k^\\alpha-(\\phi+\\xi+\\delta)k$.
params.c_star = params.k_fine .^ params.alpha - ...
               (params.phi + params.xi + params.delta) * params.k_fine;
%%
%[text] %[text:anchor:H_73036735] ## Define sample values for the $y$-axis (per-capita consumption, $c$).
params.c_fine = linspace(params.k_init, params.c0, params.nPoints);
%%
%[text] %[text:anchor:H_FD0A54C2] ## Create a lattice of $(k, c)$ points for the stream slices.
[params.K, params.C] = meshgrid(params.k_fine, params.c_fine);
%%
%[text] %[text:anchor:H_C3FDA3E4] ## Compute the time derivatives.
%[text] First, compute $\\frac{dk}{dt}$.
params.dK = RCK_f(params.K, params) - params.C - ...
           (params.phi + params.xi + params.delta) * params.K;
%[text] Similarly, compute $\\frac{dc}{dt}$.
params.dC = ((RCK_df(params.K, params) - ...
             (params.xi + params.delta + params.theta)) ...
             / params.rho - params.phi) .* params.C;
params.dC(~isfinite(params.dC)) = 0;

%[appendix]{"version":"1.0"}
%---
%[metadata:view]
%   data: {"layout":"inline","rightPanelPercent":42.1}
%---
