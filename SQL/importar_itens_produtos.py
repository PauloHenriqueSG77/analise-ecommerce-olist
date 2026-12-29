import sqlite3
import pandas as pd

itens = pd.read_csv("dados/olist_order_items_dataset.csv")
produtos = pd.read_csv("dados/olist_products_dataset.csv")

conexao = sqlite3.connect("sql/olist.db")
itens.to_sql("itens", conexao, if_exists="replace", index=False)
produtos.to_sql("produtos", conexao, if_exists="replace", index=False)
conexao.close()

print("Itens importados:", len(itens))
print("Produtos importados:", len(produtos))