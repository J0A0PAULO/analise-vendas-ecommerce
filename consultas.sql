-- 1. Faturamento total
SELECT SUM(valor_total) AS faturamento_total FROM historico_vendas;

-- 2. Faturamento por canal de venda
SELECT canal_venda, SUM(valor_total) AS total
FROM historico_vendas
GROUP BY canal_venda
ORDER BY total DESC;

-- 3. Top 5 produtos mais vendidos
SELECT p.produto, SUM(v.quantidade) AS qtd_vendida, SUM(v.valor_total) AS faturamento
FROM historico_vendas 
JOIN cadastro_produtos p ON v.cod_produto = p.cod_produto
GROUP BY p.produto
ORDER BY qtd_vendida DESC
LIMIT 5;

-- 4. Faturamento por categoria
SELECT p.categoria, SUM(v.valor_total) AS total
FROM historico_vendas v
JOIN cadastro_produtos p ON v.cod_produto = p.cod_produto
GROUP BY p.categoria
ORDER BY total DESC;

-- 5. Faturamento mensal
SELECT YEAR(data_venda) AS ano, MONTH(data_venda) AS mes, SUM(valor_total) AS total
FROM historico_vendas
GROUP BY ano, mes
ORDER BY ano, mes;