/* cap input rows for the captured run */
options obs=100;

/* run-time setup: library and export folder the script expects, backed by the work area */
options dlcreatedir;
libname DATA "%sysfunc(getoption(work))/data";
%let p_data = %sysfunc(getoption(work));

/* small mock quarterly samples */
%macro mock_q;
  %do q = 1 %to 4;
    data DATA.sample_Q&q;
      length loan_id $12;
      do i = 1 to 5;
        loan_id = cats("Q&q", "L", put(i, z3.));
        tran_flg = 1;
        oltv = 70 + i*3 + &q;
        dti = 25 + i*2;
        cscore_b = 650 + i*10;
        output;
      end;
      drop i;
    run;
  %end;
%mend mock_q;
%mock_q;
