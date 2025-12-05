-- shifter circolare destra: parametrico e generico shift a destra
-- N: lunghezza dati; M: quanto shift devo fare
entity right_shifter is
    generic (N, M: integer);
    port(
        x: in std_logic_vector (0 to N);
        y: out std_logic_vector (0 to N)
    );
end right_shifter;
architecture shift of right_shifter is 
begin 
    y <= x(N-M to N-1) & x(0 to N-M-1);
end shift;