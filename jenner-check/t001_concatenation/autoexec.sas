/* cap input rows for the captured run */
options obs=100;

/* run-time setup: libraries the script expects, backed by the work area */
options dlcreatedir;
libname DATA "%sysfunc(getoption(work))/data";
libname COMB "%sysfunc(getoption(work))/comb";

/* small mock quarterly extracts for 2006-2017 so the script has something to concatenate */
%macro mock_comb;
  %do y = 2006 %to 2017;
    data COMB.comb_&y.Q1;
      length loan_id $12 seller $8;
      loan_id = "L&y.01"; seller = "BankA"; oltv = 80; dti = 30; cscore_b = 700; act_date = mdy(3,31,&y); orig_amt = 200000; act_upb = 190000; loan_age = 2; dlq_stat = 0; zb_code = ""; output;
      loan_id = "L&y.02"; seller = "BankB"; oltv = 90; dti = 42; cscore_b = 640; act_date = mdy(3,31,&y); orig_amt = 150000; act_upb = 149000; loan_age = 3; dlq_stat = 3; zb_code = ""; output;
    run;
  %end;
%mend mock_comb;
%mock_comb;
