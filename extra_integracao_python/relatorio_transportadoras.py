import pandas as pd
from sqlalchemy import create_engine

# Antes de rodar, troque SUA_SENHA_AQUI pela senha real (nunca commite a senha real)
url = "postgresql+psycopg2://postgres:SUA_SENHA_AQUI@localhost:5432/minha_pratica"
engine = create_engine(url)

# Reproduz a consulta 5 da bateria de 10: desempenho de frete por transportadora
consulta = """
    SELECT
        t.razao_social,
        COUNT(*) AS qtd_cotacoes,
        ROUND(AVG(c.valor_frete), 2) AS frete_medio,
        MIN(c.valor_frete) AS menor_frete
    FROM cotacao c
    JOIN transportadora t ON t.id_transportadora = c.id_transportadora
    GROUP BY t.razao_social
    ORDER BY qtd_cotacoes DESC;
"""

df_desempenho = pd.read_sql(consulta, engine)
print(df_desempenho)

df_desempenho.to_csv("relatorio_desempenho_transportadoras.csv", index=False)
print("\nRelatorio exportado para relatorio_desempenho_transportadoras.csv")
