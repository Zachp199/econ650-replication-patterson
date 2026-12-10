# Limitation Notes

#This replication file was reviewed by Jacob Rigby who provided comments on the entirety of the repository. Below are five key points listed: 

1. List every required raw file in the data README. My version listed only the three persico files. nlsy79_channels.dct and nlsy79_channels-value-labels.do were missing, so he had to work out how to organize the files himself. He also mentioned that it should say clearly where the extracted files go.--Incorporated
2. Fix the root-path setup. The first Stata run failed because the root path didn't work on his machine. On a Mac, the path needs a leading slash (/Users/...). --Root path incorporated but Mac preference not included. I do not think I need to include information on Mac PC differences which can be found elsewhere. 
3. Remove mother_ft and father_ft as they are unecessary controls.--Incorporated
4. Say how the "1,430 complete observations" in the data README relates to the R regressions, where 584–602 observations are dropped for missing values.--Incorporated to remove the 1,430 number as it did not serve a purpose in the data. 
5. Give a specific reason for the 46-observation gap between the paper's 2,063 and your 2,017, rather than "data-access differences."--Incorporated--I explicitely stated that data access differences including revised files are likely to contribute to the issue. 
