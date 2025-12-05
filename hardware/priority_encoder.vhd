-- priority encoder con 6 bit ingresso e 3 di uscita:
-- è un componente con N linee di ingesso e il logaritmo di queste in uscita. 
-- fornisce in uscita la posizione dell'uno più significativo presente sulle linee di ingresso
entity priority_encoder is
    port(
        enc_in: in std_logic_vector(0 to 5);
        enc_out: out std_logic_vector(0 to 2)
    );
end priority_encoder;

architecture rtl of priority_encoder is
begin 
    with enc_in select
    enc_out <= "000" when "000000",
               "001" when "000001",
               "010" when "00001-",
               "011" when "0001--",
               "100" when "001---",
               "101" when "01----",
               "110" when "1-----",
               "---" when others;
end rtl;