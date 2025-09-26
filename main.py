
import tkinter as tk
import sqlite3
from tkinter import ttk

def select_table(event):
    selected_table = table_selection.get()
    query = f"SELECT * FROM {selected_table};"
    cursor.execute(query)
    results = cursor.fetchall()
    display_data(results)

def connect_to_database(database_name):
    conn = sqlite3.connect(database_name)
    conn.text_factory = lambda x: str(x, 'utf-8', 'ignore')  # Указываем кодировку UTF-8
    return conn

def display_data(data):
    data_listbox.delete(0, tk.END)
    for row in data:
        decoded_row = [str(cell, 'utf-8') if isinstance(cell, bytes) else cell for cell in row]
        row_str = " | ".join(map(str, decoded_row))
        data_listbox.insert(tk.END, row_str)

database_name = "comp_course.db"
connection = connect_to_database(database_name)
cursor = connection.cursor()
cursor.execute("SELECT name FROM sqlite_master WHERE type='table';")
tables = cursor.fetchall()
table_names = [table[0] for table in tables]

root = tk.Tk()
root.title("Управление базой данных")

table_selection = ttk.Combobox(root, values=table_names, font=('Arial', 12))
table_selection.grid(row=0, column=0)
table_selection.bind("<<ComboboxSelected>>", select_table)

data_listbox = tk.Listbox(root, width=100, font=('Arial', 12), selectbackground='lightgrey')
data_listbox.grid(row=1, column=0, padx=10, pady=10)

root.mainloop()
