/* Environment substitution: the original reads the xlsx with PROC IMPORT
   from the author's SAS OnDemand home directory. Here the first 100 rows of
   the same six-column sheet are provided inline. */
libname cat ".";
data cat.dados;
  infile datalines dsd;
  input ID X1 X2 X3 X4 X5;
datalines;
1,33,1,1,0,1
2,35,1,1,0,1
3,6,1,1,0,0
4,60,1,1,0,1
5,18,3,1,1,0
6,26,3,1,0,0
7,6,3,1,0,0
8,31,2,1,1,1
9,26,2,1,1,0
10,37,2,1,0,0
11,23,1,1,0,0
12,23,1,1,0,0
13,27,1,1,0,1
14,9,1,1,1,1
15,37,1,2,1,1
16,22,1,2,1,1
17,67,1,2,1,1
18,8,1,2,0,1
19,6,1,2,1,1
20,15,1,2,1,1
21,21,2,2,1,1
22,32,2,2,1,1
23,16,1,2,1,1
24,11,2,2,0,0
25,14,3,2,0,0
26,9,2,2,0,0
27,18,2,2,0,0
28,2,3,1,0,0
29,61,3,1,0,1
30,20,3,1,0,0
31,16,3,1,0,0
32,9,2,1,0,0
33,35,2,1,0,1
34,4,1,1,0,1
35,44,3,2,0,0
36,11,3,2,1,0
37,3,2,2,0,1
38,6,3,2,0,0
39,17,2,2,1,0
40,1,3,2,0,1
41,53,2,2,1,1
42,13,1,2,1,0
43,24,1,2,0,0
44,70,1,2,1,1
45,16,3,2,1,1
46,12,2,2,0,1
47,20,3,2,1,1
48,65,3,2,0,1
49,40,2,2,1,0
50,38,2,2,1,1
51,68,2,2,1,1
52,74,1,2,1,1
53,14,1,2,1,1
54,27,1,2,1,1
55,31,1,2,0,1
56,18,1,2,0,1
57,39,1,2,0,0
58,50,1,2,0,1
59,31,1,2,0,1
60,61,1,2,0,1
61,18,3,1,0,0
62,5,3,1,0,0
63,2,3,1,0,1
64,16,3,1,0,0
65,59,3,1,1,1
66,22,3,1,0,0
67,24,1,1,0,1
68,30,1,1,0,1
69,46,1,1,0,1
70,28,1,1,0,0
71,27,1,1,0,1
72,27,1,1,1,0
73,28,1,1,0,1
74,52,1,1,1,1
75,11,3,1,0,1
76,6,2,1,0,1
77,46,3,1,0,0
78,20,2,1,1,1
79,3,1,1,0,1
80,18,2,1,0,0
81,25,2,1,0,0
82,6,3,1,0,1
83,65,3,1,1,1
84,51,3,1,0,1
85,39,2,1,0,1
86,8,1,1,0,1
87,8,2,1,0,0
88,14,3,1,0,0
89,6,3,1,0,0
90,6,3,1,0,1
91,7,3,1,0,0
92,4,3,1,0,0
93,8,3,1,0,0
94,9,2,1,0,0
95,32,3,1,1,0
96,19,3,1,0,0
97,11,3,1,0,0
98,35,3,1,0,0
99,16,1,1,0,0
100,1,1,1,0,1
;
run;

proc print data= cat.dados;
run;

/* Separando a amostra em duas amostras - uma de trabalho e outra de validação*/

proc surveyselect data= cat.dados
    out=cat.worksample
    seed=1234
    sampsize=100;
run;

proc sql;
   create table cat.validsample as
   select * from cat.dados
   except
   select * from cat.worksample;
run;

proc print data= cat.worksample;
run;

proc contents data= cat.worksample;
run;

/*### primeira hipótese de trabalho ###*/
/*## Análise exploratória ##*/

proc freq data=cat.worksample;
tables x5/nocum;
LABEL x5 = 'Conta poupança';
run;


/*## Análise exploratória para todas as variáveis ##*/

proc univariate data = cat.worksample plot;
var x1 x2 x3 x4 x5;
LABEL x1 = 'Idade (em anos) do paciente'
x2 = 'Status socioeconômico'
x3 = 'Possui casa própria'
x4 = 'Setor da cidade (A ou B)'
x5 = 'Conta poupança';
run;

/*## Boxplot da variável x1 = idade do paciente ##*/
PROC SGPLOT  DATA = cat.worksample;
   VBOX x1;
   LABEL x1 = 'Idade (em anos) do paciente';
RUN; 

/*## Tabela de frequencias e gráfico de barras para a variável x2 = Status socioeconômico ##*/

proc freq data=cat.worksample;
tables x2/nocum;
run;

proc format;
value X2f 1="Superior"
2="Médio"
3="Inferior";
run;

PROC SGPLOT  DATA = cat.worksample;
   Vbar x2;
   LABEL x2 = 'Status socioeconômico';
   format  x2 x2f.;
RUN; 

/*## Tabela de frequencias e gráfico de barras para a variável x3 = Possui casa própria ##*/

proc freq data=cat.worksample;
tables x3/nocum;
run;

proc format;
value X3f 1=" Não ou Sim (financiada)"
2="Sim (Quitada)";
run;

PROC SGPLOT  DATA = cat.worksample;
   Vbar x3;
   LABEL x3 = 'Status socioeconômico';
   format  x3 x3f.;
RUN; 

/*## Tabela de frequencias e gráfico de barras para a variável x4 = Setor da cidade ##*/

proc freq data=cat.worksample;
tables x4/nocum;
run;

proc format;
value X4f 1 =" Setor A"
0 = "Setor B";
run;

PROC SGPLOT  DATA = cat.worksample;
   Vbar x4;
   LABEL x4 = 'Setor da cidade';
   format  x4 x4f.;
RUN; 

/*## Tabela de frequencias e gráfico de barras para a variável resposta x5 = Conta poupança ##*/

proc freq data=cat.worksample;
tables x5/nocum;
run;

proc format;
value X5f 1 =" Sim"
0 = "Não";
run;

PROC SGPLOT  DATA = cat.worksample;
   Vbar x5;
   LABEL x5 = 'Conta poupança';
   format  x5 x5f.;
RUN; 

/* ###Regressao Logística### */

/* Ordenando Y por ordem "decrescente" -- sucesso=(y=1) */

/* Regressao Logística - Considerando todas as variáveis*/
proc logistic data=cat.worksample descending;
 model x5 = x1 x2 x3 x4;
run;

* Testando interação;
proc logistic data=cat.worksample descending;
 model x5 = x1 | x2 | x3 | x4/lackfit;
run;

proc logistic data=cat.worksample descending;
 model x5 = x1 x2 x3 x4/lackfit;
run;

/* Resíduos - modelo saturado*/
ods graphics on;
title 'Conta poupança';
proc logistic data=cat.worksample;
model x5 = x1 x2 x3 x4/influence;
run;


/* Regressao Logística - Considerando variáveis significativas*/
proc logistic data=cat.worksample descending;
 model x5 = x1 x2;
run;

/* de Adequabilidade de Ajustamento */
proc logistic data=cat.worksample descending;
 model x5 = x1 x2/lackfit;
run;

* Testando interação - Considerando variáveis significativas*;
proc logistic data=cat.worksample descending;
 model x5 = x1 | x2 /lackfit;
run;

/* Resíduos - modelo com variáveis significativas*/
ods graphics on;
title 'Conta poupança';
proc logistic data=cat.worksample;
model x5 = x1 x2/influence;
run;

/* Regressao Logística - Considerando X2 como dumie*/
proc logistic data=cat.worksample descending;
class x2 /ref=first param=ref;
 model x5 = x1 x2;
run;

/* Adequabilidade de Ajustamento */
proc logistic data=cat.worksample descending;
class x2 /ref=first param=ref;
 model x5 = x1 x2/lackfit;
run;

* Testando interação - Considerando variáveis significativas dumie*;
proc logistic data=cat.worksample descending;
class x2 /ref=first param=ref;
 model x5 = x1 | x2/lackfit;
run;

ods graphics on;
proc logistic data=cat.worksample descending  plots(only)=oddsratio(range=clip);
class x2 /ref=first param=reference;
 model x5 = x1 x2;
 oddsratio x2;
 effectplot ;
   title 'Conta poupança';
run;

/*Análise de resíduos - modelo com Dumie*/
ods graphics on;
title 'Conta poupança';
proc logistic data=cat.worksample;
   class x2 /ref=first param=reference;
 model x5 = x1 x2/influence;
run;

