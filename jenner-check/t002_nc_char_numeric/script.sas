/* Adapted from convert.sas (NUMERIC TO CHARACTER section).
   Original read lib.NC_data via:
     libname lib '/home/u59158892/My SAS FIles';
     data NC_id; set lib.NC_data; ... run;
   Here NC_data is a small inline sample matching the real
   nc_data.sas7bdat schema (statecode, county, areacode -- US
   zipcode reference data) shipped in the repo, in place of the
   external libname. Conversion logic (put/catx into NC_tag) is
   otherwise unchanged from the source. */

data NC_data;
	length statecode $2 county areacode 8;
	input statecode $ county areacode;
	datalines;
NC 63 336
NC 67 704
NC 81 910
NC 183 252
NC 25 828
;
run;

* NUMERIC TO CHARACTER;
* Creating our two character columns;
data NC_id;
	set NC_data;
	area_c = put(areacode, 3.);
	county_c = put(county, z3.);
	* creating the NC_tag column;
	NC_tag = catx('_',statecode,county_c,area_c);
	drop area_c county_c;
run;

proc print data=NC_id;
run;
