from flask import Flask, request, render_template_string
import random

app = Flask(__name__)

HTML = """
<!DOCTYPE html>
<html>
<head>
<title>Nduka's Love Calculator</title>
<style>
body { background: #ffe6f0; font-family: Arial; text-align: center; padding-top: 60px; }
.box { background: white; width: 350px; margin: auto; padding: 30px; border-radius: 20px; box-shadow: 0 0 20px pink; }
h1 { color: #ff1493; }
input { width: 90%; padding: 12px; margin: 10px; border: 2px solid pink; border-radius: 10px; font-size: 16px; }
button { background: #ff1493; color: white; padding: 12px 30px; border: none; border-radius: 20px; font-size: 18px; cursor: pointer; }
h2 { color: #ff1493; }
</style>
</head>
<body>
<div class="box">
<h1>❤️ Nduka's Love Calculator ❤️</h1>
<form method="POST">
<input type="text" name="name1" placeholder="Your Name" required><br>
<input type="text" name="name2" placeholder="Partner Name" required><br>
<button type="submit">Calculate ❤️</button>
</form>
{% if result %}
<h2>{{name1}} and {{name2}}: {{result}}% compatibility</h2>
{% endif %}
</div>
</body>
</html>
"""

@app.route("/", methods=["GET", "POST"])
def home():
    result = None
    name1 = ""
    name2 = ""
    if request.method == "POST":
        name1 = request.form["name1"]
        name2 = request.form["name2"]
        random.seed(name1.lower() + name2.lower())
        result = random.randint(30, 100)
    return render_template_string(HTML, result=result, name1=name1, name2=name2)

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)
