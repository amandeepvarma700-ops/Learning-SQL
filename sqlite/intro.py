import sqlite3

#Look after cur.execute("""Its just MYSQL""")

# SQL TYPES - NULL, INTEGER, REAL, TEXT, BLOB
#making connection, if the database doesn't exist. SQLite creates it itself. 

con = sqlite3.connect("tutorial.db")

# In order to execute SQL statements and fetch results from SQL queries, we will need to use a database cursor. 
#Cursor is like a messenger between the Python program and the database. It's used to execute the commands. 

cur = con.cursor()

cur.execute('''
    CREATE TABLE IF NOT EXISTS videos (
            id INT PRIMARY KEY,
            NAME TEXT NOT NULL,
            time TEXT NOT NULL)
''')

#save changes
con.commit()

#check all tables in the database.
# TO PRINT

cur.execute("SELECT name FROM sqlite_master WHERE type='table';")
print(cur.fetchall())


# INSERT ROWS AND COLUMNS

con.commit()

# now we want answer of this
#Parameterized queries (? placeholders).
# How Python passes values into SQL.
# How to fetch query results (fetchone(), fetchall()).
# How to integrate SQLite with a Python application (CLI app, Flask, Streamlit, etc.).
