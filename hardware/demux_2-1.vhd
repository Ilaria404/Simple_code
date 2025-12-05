-- demultiplexer 2-a-1: prende in ingresso un segnale e in base al bit di selezione lo mette in uscita o su x1 o su x2;
entity demultiplexer is
    port(
        x: in std_logic;
        sel: in std_logic;
        y0, y1: out std_logic
    );
end demultiplexer;
architecture demux of demultiplexer is
begin 
    process(x, sel)
    if (sel = '0') then
        y0 <= x;
        y1 <= '-';
    else 
        y0 <= '-';
        y1 <= 'x';
    end if;
end demux;
architecture demux_rtl of demultiplexer is 
begin 
    y0 <= x when sel = '0' else '-';
    y1 <= x when sel = '1' else '-';
end demux_rtl;