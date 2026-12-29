import sqlite3
import pandas as pd

pedidos = pd.read_csv("dados/olist_orders_dataset.csv")

conexao = sqlite3.connect("sql/olist.db")
pedidos.to_sql("pedidos", conexao, if_exists="replace", index=False)
conexao.close()

print("Pedidos importados:", len(pedidos))