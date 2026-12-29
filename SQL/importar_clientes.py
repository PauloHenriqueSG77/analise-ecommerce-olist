import sqlite3
import pandas as pd

clientes = pd.read_csv("dados/olist_customers_dataset.csv")

conexao = sqlite3.connect("sql/olist.db")
clientes.to_sql("clientes", conexao, if_exists="replace", index=False)
conexao.close()

print("Clientes importados:", len(clientes))