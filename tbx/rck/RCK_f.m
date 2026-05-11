%[text] Defines the customizable Cobb-Douglas function f(k) in the Ramsey-Cass-Koopmans equations.
%[text] In this example we take $f(k)=k^\\alpha$, but note that many other choices are available.
%[text] See also [`RCK_Equations`](<matlab: edit RCK_Equations>), [`RCK_df`](<matlab: edit RCK_df>), [`RCK_Jacobian`](<matlab: edit RCK_Jacobian>), [`RCK_TimeElim`](<matlab: edit RCK_TimeElim>).
%[text] *Copyright 2016-2026 The MathWorks, Inc.*
function fk = RCK_f(k, params)

fk = k .^ params.alpha;

end % RCK_f

%[appendix]{"version":"1.0"}
%---
