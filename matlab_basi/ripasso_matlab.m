%variabili
x = 10;        %int
y = [1 2 3];   %vettore 
Z = [1 2 3; 4 4 4];   %matrice 2x3 composta da numeri random

%--- %d = integer; %f = float; %s = stringa;
fprintf("La variabile x: %d\n",x);
fprintf("Il vettore y:\n");
disp(y);
fprintf("La matrice Z:\n");
disp(Z);

%operatori elementari:
% >> .*, ./, .^ ---> consentono operazioni elemento per elemento; ex:
% moltiplica ogni elemento di un vettore per lo stesso numero;
% >> *, /, ^ ---> operazioni lineari/matriciali
a = x + 3;      % 10+3=13
B = x .* y;     % 10 .* [1 2 3] = [10 20 30]
%C = Z * B;      %NB: il prodotto tra matrici può essere svolto solo se: M=[x,y] N=[y,z]
B2 = [B(1:(end-1)); 1 1 ; 2 2]; %[3,2]
C = Z * B2; 

fprintf("La variabile a: %d\n",a);
fprintf("Il vettore B:\n");
disp(B);
fprintf("La matrice B2:\n");
disp(B2);
fprintf("La matrice C:\n");
disp(C);

%vettori e matrici
v = 1:10;      %vettore da 1 a 10
v2 = linspace(0,1,5);   %genera 5 punti con spazio tra questi di (1-0)/(5-1)
fprintf("Il vettore v:\n");
disp(v);
fprintf("Il vettore v2:\n");
disp(v2);

M = zeros(3,4);   %matrice di dimesione (3,4) con tutti 0
I = eye(4);       %matrice identità 4x4
fprintf("Matrice M:\n");
disp(M);
fprintf("Matrice I:\n");
disp(I);

%logica di indexing: in matlab l'indice parte da 1.
%Ci consente di considerare gli elementi sopra un dato indice, ad esempio
%se volessi accedere agli elementi del vettore v con indice >5:
idx = v > 5;
v(idx)

%Manipolazione di matrici 
M = [1 2; 4 5; 7 8]; 
fprintf("M size:\n");
size(M)           %dimensioni della matrice
fprintf("v lenght:\n");
length(v)         %lunghezza del vettore
fprintf("M reshape:\n");
reshape(M, 2, [])  %ridimensiona M di dimensioni 2x6 con 0 dove manca tutto
sort(M)
flipud(M)    %la ribalta! l'ultima riga è la prima e la prima è l'ultima e di conseguenza quell in mezzo
unique(M)    %prende tutti i valori unici in M
%concatenzione:
M1 = [1 2 3; 4 5 6];
M2 = [7 8 9; 10 11 12];
ORIZZONTALE = [M1 M2]
VERTICALE = [M1; M2]
