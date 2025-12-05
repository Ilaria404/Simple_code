-- multiplexer 4-a-1 con ingressi 8 bit;
entity multiplexer4_1_8 is
    port(
        a, b, c, d: in std_logic_vector (0 to 7);
        sel1, sel2: in std_logic;
        y: out std_logic_vector (0 to 7 )
    );
end multiplexer4_1_8; 
architecture mux of multiplexer4_1_8 is
    signal sel : std_logic_vector(0 to 1);
begin 
    sel <= sel1 & sel2;
    with sel select 
    y <= a when "00",
         b when "01",
         c when "10",
         d when "11",
         "--------" when others;
end mux;