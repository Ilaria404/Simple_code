%%
%crea un vettore v = 1:10;
% estrarre elementi pari;
% fare quadrato di ogni elemento senza for;
% calcolare somma dei primi 5 elementi;
v = 1:10;
v_pari = v(mod(v,2)==0);
v_quadrato = v .^ 2;
v_sum = sum(v(1:5));


%%
%dato il vettore x = [3 9 -2 0 5 -7 8];
% seleziona i valori positivi;
% sostituisci i negativi con 0;
% conta quanti sono i valori >4;
x = [3 9 -2 0 5 -7 8];
idx_positivi = find(x>=0);
x_positivi = x(idx_positivi)
idx_negativi = find(x<0);
x(idx_negativi) = 0;
x
%oppure
%x(x<0) = 0;


%%
%Crea una matrice casuale A=randi(10,4,5)
% estrai la 3a colonna
% calcola la somma per riga
% trova il massimo dell'intera matrice e la sua posizione
A = randi(10,4,5);    %matrice con elementi da 1 a 10, per una dimensione di 4x5
terza_colonna = A(:,3);
sum_row_by_row = sum(A,2);
[row, col] = find(A == max(max(A)));

%%
% Dato: t=0:0.01:2*pi; y=sin(t);
% plotta la sinusoide con spessore linea 2
% aggiungi titolo, assi, griglia
t = 0:0.01:2*pi;
y = sin(t);
plot(t, y, 'LineWidth', 2);
xlabel('time');
ylabel('value');
title('Sinusoide');
grid on





