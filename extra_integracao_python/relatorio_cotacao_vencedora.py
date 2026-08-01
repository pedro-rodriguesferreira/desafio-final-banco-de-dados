import pandas as pd
from sqlalchemy import create_engine, text

# Antes de rodar, troque SUA_SENHA_AQUI pela senha real (nunca commite a senha real)
url = "postgresql+psycopg2://postgres:SUA_SENHA_AQUI@localhost:5432/minha_pratica"
engine = create_engine(url)

# Pedido que o usuario quer consultar
pedido_desejado = 3

# Reproduz a consulta 10 da bateria: cotacao vencedora, filtrando 1 pedido
consulta = """
    WITH ranking_cotacoes AS (
        SELECT
            id_pedido,
            id_transportadora,
            valor_frete,
            prazo_dias,
            ROW_NUMBER() OVER (
                PARTITION BY id_pedido ORDER BY valor_frete ASC
            ) AS rn
        FROM cotacao
    )
    SELECT id_pedido, id_transportadora, valor_frete, prazo_dias
    FROM ranking_cotacoes
    WHERE rn = 1 AND id_pedido = :pedido_id;
"""

df_vencedora = pd.read_sql(
    text(consulta),
    engine,
    params={"pedido_id": pedido_desejado}
)

if df_vencedora.empty:
    print(f"Pedido {pedido_desejado} ainda nao tem cotacoes registradas.")
else:
    print(df_vencedora)
