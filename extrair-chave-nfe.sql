-- Extrai a chave de acesso de 44 dígitos do motivo de rejeição.
-- Ajuste o filtro gua_numnot conforme a nota desejada.

SELECT
    substring(ret.guaret_xmotivo::text FROM 'chNFe:([0-9]{44})') AS chave_nfe,
    ret.guaret_xmotivo,
    g.*
FROM guarda AS g
JOIN guardaretorno AS ret
    ON g.gua_id = ret.guaret_gua_id
WHERE g.gua_codfil = '007'
  AND g.gua_codser = 'CV'
  AND g.gua_numnot = '<NUMERO_DA_NOTA>'
  AND ret.guaret_xmotivo::text ~ 'chNFe:[0-9]{44}';
