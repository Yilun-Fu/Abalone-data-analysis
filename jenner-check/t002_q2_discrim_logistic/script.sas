/* The following options are described in HomeworkOptionsAnnotated.sas in compass.
   Please refer to that file to determine which settings you wish to use or modify
   for your report.
*/
*ods html close;
*options nodate nonumber leftmargin=1in rightmargin=1in;
*title;
*ods escapechar="~";
*ods graphics on / width=4in height=3in;
*ods rtf file='FileNameWithFullPath.rtf'
        nogtitle startpage=no;
*ods noproctitle;

/* The raw data in abalone.data is from

   https://archive.ics.uci.edu/ml/datasets/abalone

   from the UCI Machine Learning Repository. 

   Dua, D. and Graff, C. (2019). UCI Machine Learning Repository [http://archive.ics.uci.edu/ml]. 
   Irvine, CA: University of California, School of Information and Computer Science. 
*/
options nodate nonumber leftmargin=1in rightmargin=1in;
title "Final Project";
ods escapechar="~";
ods graphics on / width=4in height=3in;
ods rtf file='Yilun Fu FinalProject.rtf'
        nogtitle startpage=no;
ods noproctitle;

data abalone;
	infile datalines dlm=',';
	input sex $ length diameter height whole_weight meat_weight gut_weight shell_weight rings;
datalines;
M,0.455,0.365,0.095,0.514,0.2245,0.101,0.15,15
F,0.55,0.425,0.135,0.8515,0.362,0.196,0.27,14
M,0.595,0.475,0.16,1.3175,0.408,0.234,0.58,21
I,0.27,0.195,0.06,0.073,0.0285,0.0235,0.03,5
F,0.68,0.57,0.205,1.842,0.625,0.408,0.65,20
F,0.525,0.415,0.17,0.8325,0.2755,0.1685,0.31,13
I,0.33,0.25,0.105,0.1715,0.0655,0.035,0.06,7
M,0.61,0.475,0.165,1.116,0.428,0.2205,0.315,15
F,0.74,0.6,0.195,1.974,0.598,0.4085,0.71,16
F,0.675,0.545,0.195,1.7345,0.6845,0.3695,0.605,20
M,0.63,0.515,0.165,1.352,0.488,0.349,0.45,20
F,0.525,0.41,0.135,0.7085,0.293,0.1525,0.235,11
F,0.62,0.52,0.225,1.1835,0.378,0.27,0.395,23
M,0.445,0.35,0.115,0.3615,0.1565,0.0695,0.117,8
F,0.41,0.305,0.1,0.363,0.1735,0.065,0.11,11
F,0.425,0.335,0.095,0.322,0.1205,0.061,0.125,10
M,0.55,0.425,0.155,0.9175,0.2775,0.243,0.335,13
I,0.325,0.25,0.08,0.176,0.0595,0.0355,0.063,7
M,0.485,0.355,0.12,0.547,0.215,0.1615,0.14,10
M,0.575,0.45,0.165,0.9215,0.3275,0.225,0.256,12
I,0.45,0.35,0.13,0.547,0.245,0.1405,0.1405,8
F,0.635,0.5,0.15,1.376,0.6495,0.361,0.31,10
I,0.41,0.305,0.09,0.3535,0.157,0.0745,0.1,7
M,0.5,0.4,0.125,0.6725,0.336,0.12,0.1825,7
F,0.595,0.46,0.14,1.0045,0.4655,0.2095,0.2515,9
M,0.69,0.525,0.175,1.7005,0.8255,0.362,0.405,8
I,0.445,0.335,0.11,0.411,0.1985,0.0935,0.109,8
M,0.56,0.445,0.16,0.8965,0.42,0.2175,0.2215,8
F,0.62,0.48,0.16,1.1125,0.5635,0.2445,0.281,8
I,0.245,0.205,0.06,0.0765,0.034,0.014,0.0215,4
I,0.42,0.305,0.09,0.328,0.168,0.0615,0.082,6
I,0.52,0.395,0.125,0.663,0.3005,0.131,0.1905,9
M,0.575,0.46,0.155,0.892,0.4415,0.176,0.22,10
F,0.62,0.5,0.15,1.293,0.596,0.3135,0.354,10
F,0.71,0.55,0.17,1.614,0.743,0.345,0.45,11
M,0.485,0.37,0.13,0.526,0.2485,0.105,0.1555,6
F,0.63,0.49,0.225,1.336,0.6805,0.259,0.3245,10
I,0.375,0.28,0.08,0.2165,0.0935,0.0925,0.07,7
I,0.515,0.395,0.125,0.6635,0.32,0.14,0.17,8
I,0.57,0.43,0.145,0.833,0.354,0.144,0.2815,10
F,0.61,0.485,0.15,1.2405,0.6025,0.2915,0.3085,12
F,0.645,0.51,0.16,1.2415,0.5815,0.276,0.315,9
M,0.72,0.55,0.205,2.125,1.1455,0.4425,0.511,13
M,0.585,0.455,0.145,0.953,0.3945,0.2685,0.258,10
I,0.415,0.31,0.1,0.2805,0.114,0.0565,0.0975,6
I,0.545,0.43,0.14,0.687,0.2615,0.1405,0.25,9
M,0.605,0.47,0.18,1.1155,0.479,0.2565,0.321,10
M,0.655,0.52,0.17,1.1445,0.53,0.223,0.348,9
I,0.375,0.275,0.085,0.22,0.109,0.05,0.0605,7
I,0.415,0.305,0.12,0.336,0.165,0.076,0.0805,7
F,0.72,0.575,0.215,2.1,0.8565,0.4825,0.602,12
M,0.585,0.455,0.14,0.97,0.462,0.185,0.295,9
I,0.215,0.15,0.03,0.0385,0.0115,0.005,0.01,5
M,0.63,0.51,0.23,1.539,0.5635,0.2815,0.57,17
M,0.51,0.395,0.145,0.6185,0.216,0.1385,0.24,12
M,0.475,0.36,0.12,0.578,0.2825,0.12,0.17,8
M,0.64,0.52,0.2,1.407,0.566,0.304,0.455,17
M,0.175,0.135,0.04,0.0305,0.011,0.0075,0.01,5
F,0.475,0.365,0.13,0.4805,0.1905,0.114,0.1475,12
F,0.52,0.405,0.14,0.6915,0.276,0.137,0.215,11
I,0.375,0.3,0.075,0.144,0.059,0.03,0.044,7
I,0.23,0.18,0.05,0.064,0.0215,0.0135,0.02,5
M,0.575,0.45,0.155,0.948,0.429,0.206,0.259,7
I,0.375,0.29,0.1,0.219,0.0925,0.038,0.075,6
M,0.595,0.47,0.165,1.108,0.4915,0.2325,0.3345,9
I,0.335,0.25,0.08,0.167,0.0675,0.0325,0.0575,6
I,0.525,0.4,0.13,0.6445,0.345,0.1285,0.2,8
M,0.64,0.485,0.15,1.098,0.5195,0.222,0.3175,10
M,0.59,0.485,0.155,1.0785,0.4535,0.2435,0.31,9
I,0.5,0.39,0.13,0.5075,0.2115,0.104,0.1755,9
F,0.605,0.495,0.17,1.0915,0.4365,0.2715,0.335,13
M,0.67,0.525,0.195,1.4405,0.6595,0.2675,0.425,9
M,0.73,0.585,0.225,2.2305,1.2395,0.422,0.563,14
M,0.59,0.405,0.15,0.853,0.326,0.2615,0.245,9
M,0.46,0.355,0.14,0.491,0.207,0.115,0.174,10
F,0.685,0.53,0.17,1.5105,0.7385,0.3525,0.3725,10
M,0.45,0.355,0.12,0.3955,0.147,0.0765,0.145,9
M,0.63,0.51,0.19,1.4985,0.4125,0.3075,0.545,16
M,0.455,0.375,0.125,0.484,0.2155,0.102,0.165,7
M,0.605,0.485,0.175,1.145,0.4325,0.27,0.405,16
F,0.49,0.39,0.135,0.59,0.215,0.125,0.1845,12
M,0.5,0.375,0.13,0.721,0.3055,0.1725,0.22,14
F,0.65,0.545,0.185,1.5055,0.6565,0.341,0.43,10
M,0.64,0.5,0.17,1.4545,0.642,0.3575,0.354,9
F,0.64,0.475,0.175,1.1545,0.4865,0.341,0.288,9
M,0.505,0.39,0.115,0.5585,0.2575,0.119,0.1535,8
M,0.655,0.525,0.16,1.46,0.686,0.311,0.405,11
I,0.3,0.22,0.065,0.1195,0.052,0.0155,0.035,5
M,0.6,0.47,0.16,1.012,0.441,0.2015,0.305,10
I,0.35,0.25,0.1,0.4015,0.1725,0.063,0.1255,7
M,0.53,0.425,0.155,0.7905,0.307,0.171,0.2595,9
I,0.205,0.155,0.045,0.0495,0.0235,0.011,0.014,3
F,0.615,0.475,0.145,0.9525,0.3915,0.195,0.32,9
I,0.29,0.225,0.075,0.152,0.071,0.059,0.045,9
I,0.58,0.42,0.16,0.728,0.2725,0.19,0.19,14
I,0.375,0.29,0.095,0.2875,0.123,0.0605,0.08,6
M,0.61,0.49,0.16,1.146,0.597,0.246,0.265,8
M,0.625,0.5,0.175,1.0565,0.4615,0.258,0.305,10
M,0.63,0.485,0.18,1.2435,0.5175,0.308,0.37,11
F,0.6,0.5,0.17,1.13,0.4405,0.267,0.335,11
;
run;

ods text="Question 2";
ods text="~n";

ods text="In this part, the goal is to identify female abalone by using trained models. As indicated from the question, the wholesaler’s supplier wants
to identify females based on measurable quantities that can be quickly obtained without hurting the abalone. 
So length, diameter, height and whole weight will be our possible predictors.";

ods text="At the first stage, we do not consider separate infants and adults. Therefore, this is a classification problem with 'sex' as response variable.";

ods text="Let's do the Discriminant Analysis first. Here use the proportional priors.";
proc discrim data=abalone crossvalidate crosslisterr manova pool=test;
	class sex;
	var length--whole_weight;
	priors prop;
	ods select ChiSq MultStat ClassifiedCrossVal ErrorCrossVal;
run;
ods text="Since the hypothesis test reveals that the variances in each group are not equal, we will use QDA rather than LDA.
 The subsequent statistics, e.g., Wilk's Lambda, and their p-values suggest that some amount of discrimination will 
be possible by some of the independent variables";

ods text="The cross-validation predictions match the female pretty bad with probability 0.8217. 57.54 percent of females classified into 
males. The total error rate is 0.4642.";

proc discrim data=abalone crossvalidate crosslisterr manova pool=test;
	class sex;
	var length--whole_weight;
	ods select ChiSq MultStat ClassifiedCrossVal ErrorCrossVal;
run;

ods text="Use equal prior probability 0.333333 instead and the result looks like a little better with ovarall error rate 0.4626. However, the 
misclassification rate of female is still high with 0.7399 percentage.";
ods text="~n";
ods text="Since we do not need to separate male and infant, so we can consider modeling adults only since
 the supplier believes they can keep infants and adults separate.";
ods text="~n";
ods text="As before, try Discriminant Analysis with proportional priors.";


proc discrim data=abalone crossvalidate crosslisterr manova pool=test;
	class sex;
	var length--whole_weight;
	where sex ='M' or sex = 'F';
	priors prop;
	ods select ChiSq MultStat ClassifiedCrossVal ErrorCrossVal;
run;

ods text="Since the hypothesis test reveals that the variances in each group are not equal, we will use QDA rather than LDA.
 The subsequent statistics, e.g., Wilk's Lambda, and their p-values suggest that some amount of discrimination will 
be possible by some of the independent variables";

ods text="~n";
ods text="The misclassification rate of female still very high with value 0.8202, over 80 percent are wrongly classified into male.";
ods text="~n";
ods text="Consider to use stepwise discrimination to determine the best predictors for a discriminant analysis based 
on variables in the data set.";
ods text="~n";

proc stepdisc data=abalone;
	class sex;
	var length--whole_weight;
	where sex ='M' or sex = 'F';
	ods select Summary;
run;

ods text="After the stepwise procedure, we only need to keep diameter, whole_weight and height to effectively classify abalones between female and 
male";

proc discrim data=abalone crossvalidate crosslisterr manova pool=test;
	class sex;
	var diameter whole_weight height;
	where sex ='M' or sex = 'F';
	priors prop;
	ods select ChiSq MultStat ClassifiedCrossVal ErrorCrossVal;
run;

ods text="We still use the QDA rather than LDA to perform the Discriminant Analysis. With one variable less, the error rate doesn't look better.";
ods text="~n";
ods text="Let's try logistic model instead to check if that model performs better.";

proc logistic data=abalone ;
	class sex;
	model sex = length--whole_weight;
	where sex ='M' or sex = 'F';
	ods select ModelInfo ConvergenceStatus ParameterEstimates;
run;
ods text="As we have seen before, the parameter length is not significant with p value 0.6408. Let's use stepwise selection with default significance levels to choose the best set of explanatory 
variables for predicting the probability of female.";

proc logistic data=abalone ;
	class sex;
	model sex = length--whole_weight/selection=stepwise;;
	where sex ='M' or sex = 'F';
	ods select ModelInfo ModelBuildingSummary ParameterEstimates OddsRatios;
run;

ods text="Diameter, whole_weight and height are kept based on their p values are all significant and indicating the coeffients are 
different from 0 at a .05 level.";
ods text="~n";
ods text="We can also note that the parameters of diameter and height are positive, 
so increases in any of these two predictors will increase the log odds (and consequently increase the odds) 
 of being female. On the other hand, decreasing whole_weight will lead to decrease the log odds of being female.";

ods text="~n";
ods text="As for the odds ratios, the confidence intervals are pretty wide for diameter and height. 
Specifically, an increase of 1 of diameter would correspond to an expected multiplicative increase of 572.784 in the odds of being female with a 
95% confidence interval of (43.500, >999.999), a unit increase in height would 
correspond to an expected multiplicative increase of 181.617 with a 95% confidence interval of (2.512, >999.999
), and an increase of whole_weight would correspond to an expected 
multiplicative increase of 0.354 with a 95% confidence interval of (0.226, 0.556).";



* use the final model to predict probabilities;
proc logistic data=abalone noprint;
	model sex = diameter height whole_weight;
	where sex ='M' or sex = 'F';
    output predicted=pred out=abalone_out1;
run;

ods text="~n";
ods text="In addition to the default results for the final model, diagnostic plots are included here.";

* plot final model selected with residual diagnostics;
proc logistic data=abalone plots = effect;
	model sex = diameter height whole_weight;
	where sex ='M' or sex = 'F';
run;

ods text="~n";
ods text="With binary logistic regression, the females are underestimated by the model and the males overestimated. 
And Cbar in the next table of plots is also a rough analog of Cook’s distances for logistic models.";
ods text="~n";
ods text="What's more, the predicted probability plot shows the predicted function for the probability along with confidence bands and the 
original data.";

* use the final model to see model performance by 
inspecting individual probabilities;
proc logistic data=abalone noprint;
	model sex = diameter height whole_weight;
	where sex ='M' or sex = 'F';
    output predprobs=individual out=abalone_out2;
run;

* compare levels observed with levels predicted;
proc freq data=abalone_out2;
    tables sex*_into_/ nocol;
	where sex ='M' or sex = 'F';
run;
ods text="~n";
ods text="A frequency table is useful here to compare the observed sex values to the predicted groups and the _INTO_ values 
which represent the category the observation would have been placed into based on the model. Only 29.38 percent of females are 
corectly classified in to female. 70.62 percent of females are wrongly classified into male. Therefore, the 
model does not classify very well for the intended purpose.";
