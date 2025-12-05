-- multiplexer: porta in uscita uno dei due segnali di ingresso. 
-- in questo caso facciamo un 2-a-1;
-- il segnale di uscita è sempre uno e in ingresso oltre i 2 (o 4 se ho multi 4-a-1) ho segnali di SELEZIONE;
-- in 2-a-1 ho 1 sel, in 4-a-1 ho 2 sel

entity multiplexer is
    port(
        a: in std_logic;
        b: in std_logic;
        sel: in std_logic;
        y: out std_logic
    );
end multiplexer; 
architecture mux of multiplexer is
begin 
    process(a, b, sel)  -- with . . . select, si usa con un segnale e se ho il costrutto when; con process si combinano più condizioni
    if (sel = '0') then 
        y <= a;
    else 
        y <= b;
    end if;
end mux;
architecture mux_rel of multiplexer is 
begin 
    with sel select 
    y <= a when '0',
         b when '1',
         '-' when others;
end mux_rel;