import sqlite3
import pandas as pd

avaliacoes = pd.read_csv("dados/olist_order_reviews_dataset.csv")

conexao = sqlite3.connect("sql/olist.db")
avaliacoes.to_sql("avaliacoes", conexao, if_exists="replace", index=False)
conexao.close()

print("Avaliações importadas:", len(avaliacoes))