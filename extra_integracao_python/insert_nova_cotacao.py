import psycopg2

# Antes de rodar, troque SUA_SENHA_AQUI pela senha real (nunca commite a senha real)
conn = psycopg2.connect(
    host="localhost",
    database="minha_pratica",
    user="postgres",
    password="SUA_SENHA_AQUI"
)

try:
    cur = conn.cursor()

    # Passo 3: Executar - inserindo uma nova cotacao para o pedido 6
    cur.execute(
        """
        INSERT INTO cotacao (id_pedido, id_transportadora, valor_frete, prazo_dias)
        VALUES (%s, %s, %s, %s);
        """,
        (6, 3, 120.00, 4)
    )

    # Passo 4: Confirmar a transacao
    conn.commit()
    print("Cotacao inserida com sucesso para o pedido 6.")

except Exception as erro:
    print(f"Erro ao inserir cotacao: {erro}")
    conn.rollback()

finally:
    cur.close()
    conn.close()
