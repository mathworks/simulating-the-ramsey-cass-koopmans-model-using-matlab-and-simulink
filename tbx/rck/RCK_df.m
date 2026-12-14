%[text] Define the derivative of the customizable Cobb-Douglas function $f(k)$ in the Ramsey-Cass-Koopmans equations.
%[text] With $f(k)=k^\\alpha$, we have $f'(k)=\\alpha k^{\\alpha-1}$.
%[text] See also [`RCK_f`](<matlab: edit RCK_f>), [`RCK_Equations`](<matlab: edit RCK_Equations>), [`RCK_Jacobian`](<matlab: edit RCK_Jacobian>), [`RCK_TimeElim`](<matlab: edit RCK_TimeElim>).
%[text] *Copyright 2016-2026 The MathWorks, Inc.*
function df_dk = RCK_df(k, params)

df_dk = params.alpha * (k .^ (params.alpha - 1));

end % RCK_df

%[appendix]{"version":"1.0"}
%---
