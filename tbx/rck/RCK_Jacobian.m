%[text] Compute the analytical Jacobian of the RCK equation for $\\frac{dc}{dk}$.
%[text] Following the time elimination method, we have $\\frac{dc}{dk}=\\frac{(f'(k)-\\theta-\\xi-\\delta-\\rho\\phi)c}{\\rho(f(k)-c-(\\phi+\\xi+\\delta)k)}$, where $f(k)$ is the chosen Cobb-Douglas function.
%[text] By the quotient rule, the required Jacobian is $J=\\frac{d}{dc}\\frac{dc}{dk}=\\frac{b\\cdot\\frac{da}{dc}-a\\cdot\\frac{db}{dc}}{b^2}$, where $a=(f'(k)-\\theta-\\xi-\\delta-\\rho\\phi)c$ and $b=\\rho(f(k)-c-(\\phi+\\xi+\\delta)k)$ are the numerator and denominator of the expression for $\\frac{dc}{dk}$. In this case, we have $\\frac{da}{dc}=f'(k)-\\theta-\\xi-\\delta-\\rho\\phi$ and $\\frac{db}{dc}=-\\rho$.
%[text] See also [`RCK_Equations`](<matlab: edit RCK_Equations>), [`RCK_f`](<matlab: edit RCK_f>), [`RCK_df`](<matlab: edit RCK_df>), [`RCK_TimeElim`](<matlab: edit RCK_TimeElim>).
%[text] *Copyright 2016-2026 The MathWorks, Inc.*
function J = RCK_Jacobian(k, c, params)

% Define the numerator and denominator.
numerator = c * (RCK_df(k, params) - params.theta - ...
                      params.xi - params.delta - params.phi * params.rho);
denominator = params.rho * (RCK_f(k, params) - c - ...
    (params.phi + params.xi + params.delta) * k);

% Compute the derivatives of the numerator and denominator.
numeratorDerivative = RCK_df(k, params) - params.theta - ...
    params.xi - params.delta - params.phi * params.rho;
denominatorDerivative = - params.rho;

% Apply the quotient rule.
J = (numeratorDerivative * denominator - ...
     denominatorDerivative * numerator) / (denominator^2);
 
end % RCK_Jacobian

%[appendix]{"version":"1.0"}
%---
