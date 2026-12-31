/* NFL DATA "https://raw.githubusercontent.com/rfordatascience/tidytuesday/master/data/2020/2020-02-04/attendance.csv" 

WE HAVE SOME INITIAL QUESTIONS:

1) 	For each team, what is their average attendance 
	considering years between 2000 and 2019?

2) 	Which team has the highest average attendance value?

3) 	What is the average attendance by year 
	between 2005 and 2019 for all teams that made the playoffs?
	Does that look different from the mean for those that did not make it
	to the playoffs? */
  
/* We complete these questions step-by-step to demonstrate each individual process
rather than completing the code as efficiently as possible*/

/* For 1) */

/* IMPORT ATTENDANCE DATA */

/* Replaces FILENAME/PROC HTTP/PROC IMPORT: small inline sample with the same columns as attendance.csv */
data original_attendance;
	infile datalines dsd truncover;
	input team :$12. team_name :$12. year total home away week weekly_attendance;
	datalines;
Arizona,Cardinals,2000,542380,271190,271190,1,67797
Arizona,Cardinals,2000,542380,271190,271190,2,67797
Arizona,Cardinals,2000,542380,271190,271190,3,67797
Arizona,Cardinals,2001,635357,317678,317678,1,79419
Arizona,Cardinals,2001,635357,317678,317678,2,79419
Arizona,Cardinals,2001,635357,317678,317678,3,79419
Arizona,Cardinals,2019,622666,311333,311333,1,77833
Arizona,Cardinals,2019,622666,311333,311333,2,77833
Arizona,Cardinals,2019,622666,311333,311333,3,77833
Arizona,Cardinals,2020,514189,257094,257094,1,64273
Arizona,Cardinals,2020,514189,257094,257094,2,64273
Arizona,Cardinals,2020,514189,257094,257094,3,64273
Atlanta,Falcons,2000,576981,288490,288490,1,72122
Atlanta,Falcons,2000,576981,288490,288490,2,72122
Atlanta,Falcons,2000,576981,288490,288490,3,72122
Atlanta,Falcons,2001,638314,319157,319157,1,79789
Atlanta,Falcons,2001,638314,319157,319157,2,79789
Atlanta,Falcons,2001,638314,319157,319157,3,79789
Atlanta,Falcons,2019,604270,302135,302135,1,75533
Atlanta,Falcons,2019,604270,302135,302135,2,75533
Atlanta,Falcons,2019,604270,302135,302135,3,75533
Atlanta,Falcons,2020,644028,322014,322014,1,80503
Atlanta,Falcons,2020,644028,322014,322014,2,80503
Atlanta,Falcons,2020,644028,322014,322014,3,80503
Baltimore,Ravens,2000,632266,316133,316133,1,79033
Baltimore,Ravens,2000,632266,316133,316133,2,79033
Baltimore,Ravens,2000,632266,316133,316133,3,79033
Baltimore,Ravens,2001,497177,248588,248588,1,62147
Baltimore,Ravens,2001,497177,248588,248588,2,62147
Baltimore,Ravens,2001,497177,248588,248588,3,62147
Baltimore,Ravens,2019,638754,319377,319377,1,79844
Baltimore,Ravens,2019,638754,319377,319377,2,79844
Baltimore,Ravens,2019,638754,319377,319377,3,79844
Baltimore,Ravens,2020,483451,241725,241725,1,60431
Baltimore,Ravens,2020,483451,241725,241725,2,60431
Baltimore,Ravens,2020,483451,241725,241725,3,60431
Chicago,Bears,2000,699537,349768,349768,1,87442
Chicago,Bears,2000,699537,349768,349768,2,87442
Chicago,Bears,2000,699537,349768,349768,3,87442
Chicago,Bears,2001,603006,301503,301503,1,75375
Chicago,Bears,2001,603006,301503,301503,2,75375
Chicago,Bears,2001,603006,301503,301503,3,75375
Chicago,Bears,2019,547988,273994,273994,1,68498
Chicago,Bears,2019,547988,273994,273994,2,68498
Chicago,Bears,2019,547988,273994,273994,3,68498
Chicago,Bears,2020,624384,312192,312192,1,78048
Chicago,Bears,2020,624384,312192,312192,2,78048
Chicago,Bears,2020,624384,312192,312192,3,78048
Dallas,Cowboys,2000,541428,270714,270714,1,67678
Dallas,Cowboys,2000,541428,270714,270714,2,67678
Dallas,Cowboys,2000,541428,270714,270714,3,67678
Dallas,Cowboys,2001,530264,265132,265132,1,66283
Dallas,Cowboys,2001,530264,265132,265132,2,66283
Dallas,Cowboys,2001,530264,265132,265132,3,66283
Dallas,Cowboys,2019,667996,333998,333998,1,83499
Dallas,Cowboys,2019,667996,333998,333998,2,83499
Dallas,Cowboys,2019,667996,333998,333998,3,83499
Dallas,Cowboys,2020,603276,301638,301638,1,75409
Dallas,Cowboys,2020,603276,301638,301638,2,75409
Dallas,Cowboys,2020,603276,301638,301638,3,75409
;
run;

proc print data=original_attendance(obs=100); /* Check the first 100 observations to see if IMPORT worked.		*/
run;

data attendance;				/* attendance IS THE NEW DATA SET THAT WE CREATE AND SEND DATA TO 		*/
	set original_attendance;	/* original_attendance IS THE NEW DATA SET WE READ DATA FROM	 		*/
	keep 	team  				/* VARIABLE IN THE ORIGINAL DATA SET THAT RETURNS THE CITY OF THE TEAM	*/
			team_name 			/* VARIABLE IN THE ORIGINAL DATA SET THAT RETURNS THE NAME OF THE TEAM	*/
			total 				/* VARIABLE IN THE ORIGINAL DATA SET THAT RETURNS THE TOTAL ATTENDANCE ACROSS 17 WEEKS */
			year 				/* VARIABLE IN THE ORIGINAL DATA SET THAT RETURNS THE SEASON YEAR 		*/
	;
run;

/* Take a look at the first 10 observations from the data set 'attendance', to see if everything is OK */
proc print data = attendance(obs=10);
run;

/* We se that the information 'Arizona Cardinals 2000 893926 ' repeats several times */
/* Let us take a look at the ORIGINAL data set with ALL columns to see if we can figure out why this happens */
proc print data = original_attendance(obs=20);
run;
/* Repetition happens because we have a attendance values by week for each team. 	*/
/* It's not an error in the data set, it's just how it was created.					*/
/* This tells us that we can remove the duplicates in the 'attendance' data set 	*/
/* without worrying about it.														*/	


/* REMOVE DUPLICATES IN THE 'attendance' DATA SET */

proc sort 	data = attendance 				/* Input data set to READ data FROM								*/
			nodupkey 						/* PROC SORT option that tells SAS to remove duplicated values 	*/
			out = attendance_nodup;			/* Output data set to SAVE unique (non-duplicated) data TO		*/
	by team team_name year;					/* Sort the data set by these columns 							*/
run;

data attendance_nodup_filter;				/* Input data set to SAVE data TO (NOTICE THAT IN A DATA STEP 		*/
	set attendance_nodup;					/* Output data set to SAVE filtered data TO							*/
	where 2000 <= year <= 2019;				/* within 2000 and 2019	*/
run;

ODS RTF FILE = "average_attendance_output.rtf"; /* <- change u#### to your user, and YOUR_FOLDER to your folder */
	PROC MEANS 	DATA= attendance_nodup_filter 	/* Input data set to READ data FROM											 */
			MEAN							/* PROC MEANS option that tells SAS to return only the average(mean) 		 */
			;								/* END of PROC MEANS options										 		 */
	    VAR total;								/* CALL THE VARIABLE total FROM THE DATA SET THAT GIVES THE TOTAL ATTENDANCE */
	    CLASS team team_name;					/* RETURN RESULTS GROUPED BY team (TEAM CITY) AND team_name (TEAM NAME)		 */
  RUN;
ODS RTF CLOSE;
