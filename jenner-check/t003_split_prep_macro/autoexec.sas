/* cap input rows for the captured run */
options obs=100;

/* run-time setup: the PD_DATA library the script expects, backed by the work area */
options dlcreatedir;
libname PD_DATA "%sysfunc(getoption(work))/pd_data";

/* small mock DEL data set: 30 loans, 4 quarterly records each */
data PD_DATA.DEL;
  length loan_id $12 next_stat $3 fthb_flg Prop_typ Purpose Occ_stat $1;
  do i = 1 to 30;
    loan_id = cats("L", put(i, z4.));
    orig_dte = mdy(1 + mod(i,12), 1, 2013 + mod(i,5));
    Orig_amt = 100000 + 7000*i; oltv = 60 + mod(i*3,35); dti = 20 + mod(i*7,25);
    curr_rte = 3.5 + mod(i,5)/4; cscore_b = 600 + mod(i*11,180);
    loan_age = 3; hs = 1000 + i; ump = 4 + mod(i,5)/2; gdp = 2 + mod(i,3)/2; ppi = 100 + i; hpi = 150 + i;
    Num_unit = 1; fthb_flg = "N"; Prop_typ = "SF"; Purpose = "P"; Occ_stat = "P";
    do q = 1 to 4;
      act_date = intnx("quarter", orig_dte, q);
      act_upb = Orig_amt * (1 - 0.02*q);
      next_stat = ifc(mod(i+q,5)=0, "SDQ", "DEL");
      output;
    end;
  end;
  format orig_dte act_date date9.;
  drop i q;
run;
