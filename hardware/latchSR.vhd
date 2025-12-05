-- latch SR
entity latchSR is
    port(
        S: in std_logic;
        R: in std_logic;
        E: in std_logic;
        Q: out std_logic
    );
end latchSR;
architecture lsr of latchSR is 
begin 
    process(S, R, E);
        if (E = '1') then 

    end process;
end lsr;
