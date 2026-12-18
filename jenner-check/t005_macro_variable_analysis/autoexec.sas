/* cap input rows for the captured run */
options obs=100;

/* run-time setup: the PD_DATA library the script expects, backed by the work area */
options dlcreatedir;
libname PD_DATA "%sysfunc(getoption(work))/pd_data";

/* mock loan-level data with the macroeconomic columns the script analyses */
data PD_DATA.data;
  call streaminit(2024);
  do i = 1 to 100;
    loan_id = cats("L", put(i, z4.));
    base = rand("normal");
    HS      = 1000 + 80*base + 40*rand("normal");
    GDP     = 2 + 0.6*base + 0.8*rand("normal");
    UMP     = 6 - 0.9*base + 0.5*rand("normal");
    Rate    = 3 + 0.5*rand("normal") + 0.2*base;
    PPI     = 200 + 15*base + 10*rand("normal");
    Permits = 900 + 60*base + 50*rand("normal");
    Payroll = 130000 + 2000*base + 1500*rand("normal");
    HPI     = 150 + 12*base + 8*rand("normal");
    output;
  end;
  drop i base;
run;
