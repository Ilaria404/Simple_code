%%
%Senza usare cicli, data una matrice 1000x1000:
% calcola un vettore s contenete la somma di ogni colonna
% trova le colonne il cui valore medio supera 0.51
M = rand(1000);
s = sum(M,1);
m = mean(M,1);
idx = m > 0.51;

%%
%Genera un vettore r di 1e6 elementi dove r(i) = sqrt(i) + log(i)
%usa un ciclo ma prealloca la memoria

N = 1e6;
r = zeros(N,1);
for i=1:N
    r(i) = sqrt(i) + log(i);
end


