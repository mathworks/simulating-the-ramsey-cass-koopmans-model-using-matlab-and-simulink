%[text] Function defining the right-hand sides of the two coupled ordinary differential equations defining the Ramsey-Cass-Koopmans model.
%[text] We have $\\frac{d\\mathbf{Y}}{dt}=\\left\[\\begin{array}{c}dk/dt \\\\ dc/dt\\end{array}\\right\]$, where $\\frac{dk}{dt}=f(k)-c-(\\phi+\\xi+\\delta)k$ and $\\frac{dc}{dt}=c\\left(\\frac{f'(k)-\\theta-\\xi-\\delta}{\\rho}-\\phi\\right)$, where $f(k)$ is the chosen Cobb-Douglas function.
%[text] See also [`RCK_f`](<matlab: edit RCK_F>), [`RCK_df`](<matlab: edit RCK_df>), [`RCK_Jacobian`](<matlab: edit RCK_Jacobian>), [`RCK_TimeElim`](<matlab: edit RCK_TimeElim>).
%[text] *Copyright 2016-2026 The MathWorks, Inc.*
function dY_dt = RCK_Equations(t, Y, params) %#ok<INUSL>

% Extract k and c.
k = Y(1);
c = Y(2);

% Write down the equations for dk/dt and dc/dt.
dY_dt(1, 1) = RCK_f(k, params) - c - ...
              (params.phi + params.xi + params.delta) * k; % dk/dt

dY_dt(2, 1) = ( ( RCK_df(k, params) - params.theta - params.xi - ...
                  params.delta ) / params.rho - params.phi ) * c; % dc/dt      

end % RCK_Equations

%[appendix]{"version":"1.0"}
%---
