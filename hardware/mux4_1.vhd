-- multiplexer: porta in uscita uno dei due segnali di ingresso. 
-- in questo caso facciamo un 2-a-1;
-- il segnale di uscita è sempre uno e in ingresso oltre i 2 (o 4 se ho multi 4-a-1) ho segnali di SELEZIONE;
-- in 2-a-1 ho 1 sel, in 4-a-1 ho 2 sel

entity multiplexer4_1 is
    port(
        a, b, c, d: in std_logic;
        sel1, sel2: in std_logic;
        y: out std_logic
    );
end multiplexer4_1; 
architecture mux of multiplexer4_1 is
    signal sel : std_logic_vector(0 to 1);
begin 
    sel <= sel1 & sel2;
    process(a, b, c, d sel)  -- with . . . select, si usa con un segnale e se ho il costrutto when; con process si combinano più condizioni
    if (sel = "00") then 
        y <= a;
    elsif (sel = "01") then
        y <= b;
    elsif (sel = "10") then 
        y <= c;
    elsif (sel = "11") then 
        y <= d;
    else 
        y <= '-';    
    end if;
end mux;
architecture mux_rel of multiplexer4_1 is 
    signal sel : std_logic_vector(0 to 1);
begin 
    sel <= sel1 & sel2;
    with sel select 
    y <= a when "00",
         b when "01",
         c when "10",
         d when "11",
         '-' when others;
end mux_rel;