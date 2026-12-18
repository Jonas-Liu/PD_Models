/* cap input rows for the captured run */
options obs=100;

/* run-time setup: write two small pipe-delimited mock files (acquisition and performance) next to the work area */
filename acqmock "%sysfunc(getoption(work))/Acquisition_2010Q1.txt";
filename prfmock "%sysfunc(getoption(work))/Performance_2010Q1.txt";

data _null_;
  file acqmock;
  put "100000000001|R|BANK OF EXAMPLE, N.A.|4.875|200000|360|03/2010|05/2010|80|80|1|35|720|N|P|SF|1|P|NC|278||FRM||1|";
  put "100000000002|B|SAMPLE MORTGAGE CO|5.125|150000|360|02/2010|04/2010|90|90|2|42|665|Y|R|PU|1|P|VA|235||FRM||1|";
  put "100000000003|C|EXAMPLE FUNDING LLC|4.750|310000|360|03/2010|05/2010|70|70|1|28|770|N|C|SF|1|I|NC|277||FRM||1|";
run;

data _null_;
  file prfmock;
  put "100000000001|03/01/2010|BANK OF EXAMPLE, N.A.|4.875|199500|1|359|359|02/2040|27401|0|N|||||||||||||||||||||";
  put "100000000001|04/01/2010|BANK OF EXAMPLE, N.A.|4.875|199000|2|358|358|02/2040|27401|0|N|||||||||||||||||||||";
  put "100000000002|03/01/2010|SAMPLE MORTGAGE CO|5.125|149700|1|359|359|01/2040|23501|1|N|||||||||||||||||||||";
  put "100000000003|03/01/2010|EXAMPLE FUNDING LLC|4.750|309500|1|359|359|02/2040|27701|0|N|||||||||||||||||||||";
run;
