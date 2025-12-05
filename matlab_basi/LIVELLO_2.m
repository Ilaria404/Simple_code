%%
%Richiamo a funzione da me scritta per mean, varianza e valori NON zero
v = 1:5;
[m, vz, nan] = stats_vec(v)

%%
%Data la matrice A = [1 2 NaN; 4 5 6; NaN 3 1];
% rimuovi tutte le righe contenenti NaN
% ottieni una matrice pulita
A = [1 2 NaN; 4 5 6; NaN 3 1];
A_clean = A(~any(isnan(A),2), :);
% isnan(A) fa una matrice di 0 e 1 dove 1=NaN
%any(isnan(A)) true per le righe che hanno ALMENO un NaN
% la tilde è la negazione quindi tiene le righe SENZA NaN

