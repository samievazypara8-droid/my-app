from http.server import HTTPServer, SimpleHTTPRequestHandler
import json
import sqlite3
import os

DB_PATH = "backend/shop.db"

def init_db():
    conn = sqlite3.connect(DB_PATH)
    with open("backend/database.sql", "r") as f:
        sql_script = f.read()
    conn.executescript(sql_script)
    conn.commit()
    conn.close()

class ShopHandler(SimpleHTTPRequestHandler):
    def do_GET(self):
        if self.path == "/api/products":
            conn = sqlite3.connect(DB_PATH)
            cursor = conn.cursor()
            cursor.execute("SELECT product_id, name, category, size, price FROM products")
            rows = cursor.fetchall()
            conn.close()
            products = [{"id": r[0], "name": r[1], "category": r[2], "size": r[3], "price": r[4]} for r in rows]
            self.send_response(200)
            self.send_header("Content-Type", "application/json")
            self.end_headers()
            self.wfile.write(json.dumps(products).encode())
        else:
            super().do_GET()

    def do_POST(self):
        if self.path == "/api/register":
            content_length = int(self.headers["Content-Length"])
            body = json.loads(self.rfile.read(content_length))
            conn = sqlite3.connect(DB_PATH)
            cursor = conn.cursor()
            try:
                cursor.execute(
                    "INSERT INTO users (username, email, password) VALUES (?, ?, ?)",
                    (body["username"], body["email"], body["password"])
                )
                conn.commit()
                message = f"Welcome, {body['username']}! Account created."
            except sqlite3.IntegrityError:
                message = "Email already registered."
            conn.close()
            self.send_response(200)
            self.send_header("Content-Type", "application/json")
            self.end_headers()
            self.wfile.write(json.dumps({"message": message}).encode())

if __name__ == "__main__":
    if not os.path.exists(DB_PATH):
        init_db()
    print("Server running at http://localhost:8000")
    HTTPServer(("localhost", 8000), ShopHandler).serve_forever()
