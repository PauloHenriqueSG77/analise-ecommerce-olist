import sqlite3
import sys

with open(sys.argv[1], encoding="utf-8") as arquivo:
    consulta = arquivo.read()

conexao = sqlite3.connect("sql/olist.db")
for linha in conexao.execute(consulta):
    print(linha)
conexao.close()