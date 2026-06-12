/* Speed programming tip: compute p-values and probit values
   on the command line using %sysfunc - no PROC step needed */
%put %sysfunc(probnorm(1.96));   /* 0.975 */
%put %sysfunc(probit(.95));      /* 1.64 */

data _null_;
  pval = probnorm(1.96);
  probit_val = probit(0.95);
  put "P(Z < 1.96) = " pval 6.4;
  put "Probit(0.95) = " probit_val 6.4;
run;
