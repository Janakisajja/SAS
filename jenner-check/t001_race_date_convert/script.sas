/* Adapted from convert.sas (CHARACTER TO NUMERIC section).
   Original read lib.race via:
     libname lib '/home/u59158892/My SAS FIles';
     data race_new; set lib.race; date = input(race_date,date9.); run;
   Here race is a small inline sample matching the real race.sas7bdat
   schema (race_name, race_date char date9., distance_MPH) shipped in
   the repo, in place of the external libname. Conversion logic is
   otherwise unchanged from the source. */

data race;
	length race_name $40 race_date $9 distance_MPH 8;
	input race_name & $40. race_date $9. distance_MPH;
	datalines;
Let's Sleigh Holiday 5k                 01Dec2019 6.20
River Run                               13Sep2019 6.55
Gladiator 5k                            29Nov2019 5.85
North Street Dash                       16Oct2019 6.90
Run Like a Girl Half Marathon           25Aug2019 6.10
;
run;

* CHARACTER TO NUMERIC;
* Creating the DATE, numeric column before dropping, renaming, or formatting columns;
data race_new;
	set race;
	date = input(race_date,date9.);
run;

* Dropping, renaming, and formatting columns;
data race_new;
	set race(rename=(race_date=old));
	race_date = input(old,date9.);
	drop old;
	format race_date mmddyy10.;
run;

proc print data=race_new;
run;
