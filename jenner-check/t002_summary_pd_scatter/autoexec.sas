/* cap input rows for the captured run */
options obs=100;

/* run-time setup: libraries and report path the script expects, backed by the work area */
options dlcreatedir;
libname DATA "%sysfunc(getoption(work))/data";
%let p_report = %sysfunc(getoption(work));

/* small mock loan-level sample for Q1 */
data DATA.sample_Q1;
  length loan_id $12 zb_code $2;
  do i = 1 to 30;
    loan_id = cats("L", put(i, z4.));
    oltv = 60 + mod(i*7, 35);
    dti = 20 + mod(i*5, 30);
    cscore_b = 600 + mod(i*13, 200);
    orig_amt = 100000 + i*5000;
    act_upb = orig_amt - 1000*i;
    do q = 1 to 3;
      act_date = intnx("quarter", mdy(1,1,2010), q-1);
      loan_age = 3*q;
      dlq_stat = 0;
      zb_code = "";
      if mod(i,7) = 0 and q = 3 then dlq_stat = 4;
      if mod(i,11) = 0 and q = 3 then do; dlq_stat = 999; zb_code = "01"; end;
      output;
    end;
  end;
  format act_date date9.;
  drop i q;
run;

/* the script's first block reads the combined sample */
data DATA.sample;
  set DATA.sample_Q1;
run;
