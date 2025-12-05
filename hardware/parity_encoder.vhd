-- parity encoder
-- calcola la parità della parola in ingresso cieè i numero di 1 che compaiono nella stringa
-- esistono due parità: 
-- - partià pari: se il numero di uno presente nella parola è pari -> bit parità=0;
-- - parità dispari: se il numero di uno presente nella parola è dispari -> bit parità=0;

entity parity_encoder is
    port(
        penc_in: in std_logic_vector(o to 2);
        penc_out: out std_logic
    );
end parity_encoder;

architecture rtl of parity_encoder is
begin
    with penc_in select 
        penc_out <= "0" when "000",
                    "1" when "001",
                    "1" when "010",
                    "0" when "011",
                    "1" when "100",
                    "0" when "101",
                    "0" when "110",
                    "1" when "111", 
                    "-" when others;                                                                                                                       
end rtl;