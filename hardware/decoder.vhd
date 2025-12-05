--decoder 3-a-8: 
-- il decoder è un elemento che ha N linee di ingresso e 2^N linee di uscita
-- solitamente viene utilizzato per decodificare un indirizzo di memoria 
-- definizione interfaccia:
entity decoder3_8 is
    port (
        dec_in: in std_logic_vector(0 to 2);
        dec_out: out std_logic_vector(0 to 7)
    );
end decoder3_8;
-- definizione funzionamento:
-- sto usando un std_logic_vector quindi ho almeno 9 combinazioni se non ricordo male
architecture rtl of decoder3_8 is
begin
    with dec_in select
        dec_out <= "00000001" when "000",
                   "00000010" when "001",
                   "00000100" when "010",
                   "00001000" when "011",
                   "00010000" when "100",
                   "00100000" when "101",
                   "01000000" when "110",
                   "10000000" when "111",
                   "--------" when others;
end rtl;