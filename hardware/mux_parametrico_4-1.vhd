-- multiplexer 4-a-1 parametrico;
entity multiplexer4_1_parametrico is
    generic(N: integer);
    port(
        a, b, c, d: in std_logic_vector (0 to N-1);
        sel: in std_logic_vector (0 to 1);  --perchè sempre 4-1
        y: out std_logic_vector (0 to N-1)
    );
end multiplexer4_1_parametrico; 
architecture mux of multiplexer4_1_parametrico is
    signal sel : std_logic_vector(0 to 1);
begin 
    with sel select 
    y <= a when "00",
         b when "01",
         c when "10",
         d when "11",
         (others => '-') when others;
end mux;