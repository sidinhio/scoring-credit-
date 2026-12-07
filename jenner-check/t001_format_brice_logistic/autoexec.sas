/* cap input rows for the captured run */
options obs=100;

/* formats as defined in Format_V2.sas */
PROC FORMAT;
    VALUE AGEformatN
	  LOW -< 30 = "< 30 ans"
	  30 -< 60 = "[30 - 60 ans["
	  60 - HIGH   = "> 60 ans";
RUN;

PROC FORMAT;
    VALUE REVENUformat
	  LOW   -<3 = "1"
	  3 - HIGH   = "2";
RUN;

PROC FORMAT;
    VALUE MONTANT_EPARGNEformat
	  LOW - < 5 = "1"
	  5 -  < 15 = "2"
	  15 -  HIGH   = "3";
RUN;

PROC FORMAT;
    VALUE MNTTOTMVTAFFformat
	  LOW   -< 8 = "1"
	  8 -< 15 = "2"
	  15 - HIGH   = "3";
RUN;

PROC FORMAT;
    VALUE SLDFINMMSCPTformat
	  LOW   -< 8 = "1"
	  8 -< 15 = "2"
	  15 - HIGH   = "3";
RUN;

PROC FORMAT;
    VALUE MINSOLDE_PARformat
	  LOW   -< 11 = "1"
	  11 -< 17= "2"
	  17 - HIGH   = "3";
RUN;

PROC FORMAT;
    VALUE ANCIENNETEformat
	  LOW   -< 9 = "1"
	  9 -< 15= "2"
	  15 - HIGH   = "3";
RUN;

/* small stand-in for the 'quantiles' table the script reads: 100 rows, deterministic */
data quantiles;
  do i = 1 to 100;
    AGE = 20 + mod(i*7, 50);
    dIREVENU_M1 = 1 + mod(i*3, 6);
    dMONTANT_EPARGNE = 1 + mod(i*5, 20);
    CODSITFAM = mod(i*11, 4);
    dMNTTOTMVTAFF = 1 + mod(i*7, 20);
    dSLDFINMMSCPT = 1 + mod(i*13, 20);
    dMINSOLDE_PAR = 1 + mod(i*17, 20);
    dANCIENNETE = 1 + mod(i*19, 20);
    u = mod(i*i*7919 + i*104729, 1000)/1000;
    top_degrad_dd_3 = (u + 0.15*(AGE < 30) + 0.1*(dIREVENU_M1 < 3) + 0.1*(dMNTTOTMVTAFF >= 15) > 0.8);
    output;
  end;
  drop i u;
run;
