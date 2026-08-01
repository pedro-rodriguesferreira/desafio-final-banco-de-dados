import psycopg2

# Passo 1: Conectar
# Antes de rodar, troque SUA_SENHA_AQUI pela senha real (nunca commite a senha real)
conn = psycopg2.connect(
    host="localhost",
    database="minha_pratica",
    user="postgres",
    password="SUA_SENHA_AQUI"
)

# Passo 2: Criar cursor
cur = conn.cursor()

# Passo 3: Executar (reproduz a consulta 4 da bateria de 10)
consulta = """
    SELECT p.id_pedido, p.data_pedido, p.valor_total
    FROM pedido p
    LEFT JOIN cotacao c ON c.id_pedido = p.id_pedido
    WHERE c.id_pedido IS NULL;
"""
cur.execute(consulta)

# Passo 4: Buscar todas as linhas
pedidos_sem_cotacao = cur.fetchall()

if not pedidos_sem_cotacao:
    print("Nenhum pedido pendente de cotacao no momento.")
else:
    print(f"{len(pedidos_sem_cotacao)} pedido(s) aguardando cotacao:\n")
    for pedido in pedidos_sem_cotacao:
        id_pedido, data_pedido, valor_total = pedido
        print(f"Pedido #{id_pedido} | Data: {data_pedido} | Valor: R$ {valor_total}")

# Passo 5: Fechar
cur.close()
conn.close()
