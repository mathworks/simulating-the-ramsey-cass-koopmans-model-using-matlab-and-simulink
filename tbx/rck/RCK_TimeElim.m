%[text] Right-hand side of the Ramsey-Cass-Koopmans differential equation for $\\frac{dc}{dk}$ obtained after applying the time elimination method, i.e. writing $\\frac{dc}{dk}$ as $\\frac{dc/dt}{dk/dt}$ and simplifying the result.
%[text] We have $\\frac{dc}{dk}=\\frac{(f'(k)-\\theta-\\xi-\\delta-\\rho\\phi)c}{\\rho(f(k)-c-(\\phi+\\xi+\\delta)k)}$, where $f(k)$ is the chosen Cobb-Douglas function.
%[text] See also [`RCK_Equations`](<matlab: edit RCK_Equations>), [`RCK_f`](<matlab: edit RCK_f>), [`RCK_df`](<matlab: edit RCK_df>), [`RCK_Jacobian`](<matlab: edit RCK_Jacobian>).
%[text] *Copyright 2016-2026 The MathWorks, Inc.*
function dc_dk = RCK_TimeElim(k, c, params)

% Compute the numerator.
numerator = (RCK_df(k, params) - params.theta - params.xi - params.delta ...
    - params.rho * params.phi) * c;
% Compute the denominator.
denominator = params.rho * (RCK_f(k, params) - c - ...
    (params.phi + params.xi + params.delta) * k);

% Compute the derivative dc/dk.
dc_dk = numerator / denominator;

end % RCK_TimeElim

%[appendix]{"version":"1.0"}
%---
