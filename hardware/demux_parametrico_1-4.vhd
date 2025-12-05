-- demux 1-4 parametrico 
entity demultiplexer is 
    generic (N: integer)
    port(
        x: in std_logic_vector(0 to N-1);
        sel: in std_logic_vector(0 to 1);
        a, b, c, d: out std_logic_vector (0 to N-1)
    );
end demultiplexer;
architecture demux of demultiplexer is 
begin 
    a <= x when sel = "00" else (others => '-');
    b <= x when sel = "01" else (others => '-');
    c <= x when sel = "10" else (others => '-');
    d <= x when sel = "11" else (others => '-');
end demux;