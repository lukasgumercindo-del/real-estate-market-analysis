SELECT COUNT(*) FROM tb_imoveis_sp;

CREATE OR REPLACE VIEW vw_resumo_bairros AS
SELECT 
	bairro,
	COUNT(*) AS total_imoveis,
	ROUND(AVG(preco)::NUMERIC, 2) AS preco_medio,
	ROUND(AVG(area_m2)::NUMERIC, 2) AS area_media,
	ROUND(AVG(preco_m2)::NUMERIC, 2) as preco_m2_medio,
	MIN(preco) AS preco_minimo,
	MAX(preco) AS preco_maximo
FROM tb_imoveis_sp
GROUP BY bairro
HAVING COUNT(*) >=10
ORDER BY preco_m2_medio DESC;

CREATE OR REPLACE VIEW vw_top_bairros_m2 AS 
SELECT
	bairro,
	COUNT(*) AS quantidade_moveis,
	ROUND(AVG(preco_m2)::NUMERIC, 2) AS avg_preco_m2,
	ROUND(AVG(preco)::NUMERIC, 2) AS avg_preco_total
FROM tb_imoveis_sp
GROUP BY bairro
HAVING COUNT(*) >= 15
LIMIT 15;

CREATE OR REPLACE VIEW vw_oportunidades_mercado AS
SELECT
	"ID" as id,
	bairro, 
	preco,
	area_m2,
	preco_m2,
	quartos,
	vagas_garagem,
	endereco
FROM tb_imoveis_sp
WHERE abaixo_do_preco = TRUE
ORDER BY preco_m2 ASC;