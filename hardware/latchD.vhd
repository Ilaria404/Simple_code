-- latch D: ci vorrebbe il ramo else per essere più corretto ma va bene anche così
entity latchD is 
    port(
        D: in std_logic;
        E: in std_logic;
        Q: out std_logic;
    );
end latchD;
architecture ld of latchD is
begin 
    process(D, E)
        if (E = '1') then
            Q <= D;
        end if; 
    end process;
end ld;