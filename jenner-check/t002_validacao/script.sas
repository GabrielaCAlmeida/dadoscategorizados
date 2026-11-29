/* Environment substitution: cat.validsample is produced in the original by
   the PROC SQL EXCEPT step from the full 196-row sheet. Here the rows after
   the first 100 are provided inline so the validation section runs as written. */
libname cat ".";
data cat.validsample;
  infile datalines dsd;
  input ID X1 X2 X3 X4 X5;
datalines;
101,6,1,1,0,1
102,27,1,1,0,1
103,25,1,1,0,1
104,18,1,1,0,0
105,37,3,1,0,0
106,33,3,1,1,0
107,27,2,1,0,0
108,2,1,1,0,0
109,8,2,1,0,0
110,5,1,1,0,0
111,1,1,1,0,1
112,32,1,1,0,0
113,25,1,1,1,1
114,15,1,2,0,0
115,15,1,2,0,1
116,26,1,2,0,1
117,42,1,2,1,1
118,7,1,2,0,1
119,2,1,2,0,0
120,65,1,2,1,1
121,33,2,2,0,1
122,8,2,2,1,0
123,30,2,2,0,0
124,5,3,2,0,0
125,15,3,2,0,0
126,60,3,2,1,1
127,13,3,2,1,1
128,70,3,1,0,1
129,5,3,1,0,0
130,3,3,1,0,1
131,50,2,1,0,1
132,6,2,1,0,0
133,12,2,1,0,1
134,39,3,2,1,0
135,15,2,2,0,1
136,35,2,2,1,0
137,2,2,2,0,1
138,17,3,2,0,0
139,43,3,2,1,1
140,30,2,2,0,1
141,11,1,2,0,1
142,39,1,2,1,1
143,32,1,2,0,1
144,17,1,2,0,1
145,3,3,2,0,1
146,7,3,2,0,0
147,2,2,2,0,0
148,64,2,2,1,1
149,13,1,2,1,1
150,15,2,2,1,1
151,48,2,2,0,1
152,23,1,2,0,1
153,48,1,2,1,0
154,25,1,2,0,1
155,12,1,2,0,1
156,46,1,2,1,1
157,79,1,2,0,1
158,56,1,2,0,1
159,8,1,2,0,1
160,29,3,1,1,0
161,35,3,1,1,0
162,11,3,1,1,0
163,69,3,1,0,1
164,21,3,1,1,0
165,13,3,1,0,0
166,21,1,1,0,1
167,32,1,1,1,1
168,24,1,1,1,0
169,24,1,1,0,1
170,73,1,1,0,1
171,42,1,1,0,1
172,34,1,1,1,1
173,30,2,1,0,0
174,7,2,1,0,0
175,29,3,1,1,0
176,22,3,1,1,0
177,38,2,1,0,1
178,13,2,1,0,1
179,12,2,1,0,1
180,42,3,1,0,0
181,17,3,1,1,0
182,21,3,1,0,1
183,34,1,1,0,1
184,1,3,1,0,0
185,14,2,1,0,0
186,16,2,1,0,0
187,9,3,1,0,0
188,53,3,1,0,0
189,27,3,1,0,0
190,15,3,1,0,0
191,9,3,1,0,0
192,4,2,1,0,1
193,10,3,1,0,1
194,31,3,1,0,0
195,85,3,1,0,1
196,24,2,1,0,0
;
run;

/* ###VALIDAÇÂO#### */

proc freq data=cat.validsample;
tables x5/nocum;
LABEL x5 = 'Conta poupança';
run;

proc univariate data = cat.validsample plot;
var x1 x2 x3 x4 x5;
LABEL x1 = 'Idade (em anos) do paciente'
x2 = 'Status socioeconômico'
x3 = 'Possui casa própria'
x4 = 'Setor da cidade (A ou B)'
x5 = 'Conta poupança';
run;

/*## Boxplot da variável x1 = idade do paciente ##*/
PROC SGPLOT  DATA = cat.validsample;
   VBOX x1;
   LABEL x1 = 'Idade (em anos) do paciente';
RUN; 

/*## Tabela de frequencias e gráfico de barras para a variável x2 = Status socioeconômico ##*/

proc freq data=cat.validsample;
tables x2/nocum;
run;

proc format;
value X2f 1="Superior"
2="Médio"
3="Inferior";
run;

PROC SGPLOT  DATA = cat.validsample;
   Vbar x2;
   LABEL x2 = 'Status socioeconômico';
   format  x2 x2f.;
RUN; 

/*## Tabela de frequencias e gráfico de barras para a variável x3 = Possui casa própria ##*/

proc freq data=cat.validsample;
tables x3/nocum;
run;

proc format;
value X3f 1=" Não ou Sim (financiada)"
2="Sim (Quitada)";
run;

PROC SGPLOT  DATA = cat.validsample;
   Vbar x3;
   LABEL x3 = 'Status socioeconômico';
   format  x3 x3f.;
RUN; 

/*## Tabela de frequencias e gráfico de barras para a variável x4 = Setor da cidade ##*/

proc freq data=cat.validsample;
tables x4/nocum;
run;

proc format;
value X4f 1 =" Setor A"
0 = "Setor B";
run;

PROC SGPLOT  DATA = cat.validsample;
   Vbar x4;
   LABEL x4 = 'Setor da cidade';
   format  x4 x4f.;
RUN; 

/*## Tabela de frequencias e gráfico de barras para a variável resposta x5 = Conta poupança ##*/

proc freq data=cat.validsample;
tables x5/nocum;
run;

proc format;
value X5f 1 =" Sim"
0 = "Não";
run;

PROC SGPLOT  DATA = cat.validsample;
   Vbar x5;
   LABEL x5 = 'Conta poupança';
   format  x5 x5f.;
RUN; 

/* ###Regressao Logística### */

/* Ordenando Y por ordem "decrescente" -- sucesso=(y=1) */

/* Regressao Logística - Considerando todas as variáveis*/

proc glimmix data = cat.validsample;
 model x5 = x1 x2 x3 x4/link=logit dist=bin solution;
 store parameter_dat;
 output out=pre pred(noblup ilink)=p;
run;

* create probability deciles, and the ranks of probability <rank_p>;
proc rank data=pre out=ranky descending groups=10;
 var p;
 ranks rank_p;
run;
*output the median probability by deciles (‘rank_p’);
proc sort data = ranky;
by rank_p;
run; 

proc means data=ranky median mean;
 var p ;
 by rank_p;
 output out=median_pr median=median_predict_p mean=mean_predict;
run;

*output the observed transfusion rates by deciles, which is the number of
rbc events divided by the total number of observations in each decile;
proc sql;
 create table observe_pr as
 select sum(x5) as no_events, count (*) as no_obs, calculated
no_events/ calculated no_obs as observe_pr, rank_p
 from ranky
 group by rank_p;
quit;
* create the merge dataset that include the median probability and observed
transfusion rate in each decile;
data merge1;
 merge observe_pr median_pr;by rank_p;
run; 

*Plot the calibration Graph;
proc sgplot data=merge1;
 scatter x=observe_pr y=median_predict_p;
 lineparm x=0 y=0 slope=1; /** plot the reference line **/
 xaxis grid; yaxis grid;
run;


