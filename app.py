from webbrowser import get

from flask import Flask, render_template, request, redirect,session
import mysql.connector

app = Flask(__name__)
app.secret_key = "12345"

def get_db():
    return mysql.connector.connect(
        host="localhost",
        port=3307,
        user="root",
        password="",
        database="crud"
    )
@app.route("/")
def home():
    if 'res' not in session:
        return redirect("/login")
    u=session['res']
    db=get_db()
    cur = db.cursor()
    cur.execute("SELECT amt FROM total WHERE name = %s ORDER BY id DESC LIMIT 1",(u,))
    res1=cur.fetchone()
    cur.close()
    db.close()
    return render_template("index.html", res=res1,uname=u)
@app.route("/signin",methods=['GET','POST'])
def signin():
    if request.method == 'POST':
        u=request.form['textfield']
        e=request.form['textfield3']
        p=request.form['textfield2']
        db=get_db()
        cur=db.cursor()
        cur.execute("INSERT INTO users (name,email,password) VALUES(%s , %s, %s)",(u,e,p))
        db.commit()
        cur.close()
        db.close()
        return render_template("login.html")
    return render_template("signin.html")

@app.route("/login",methods=['GET','POST'] )
def login():
    if request.method == 'POST':
        u=request.form['textfield']
        p=request.form['textfield2']
        db=get_db()
        cur=db.cursor()
        cur.execute("SELECT * FROM users WHERE name =%s AND password = %s",(u,p))
        res=cur.fetchone()
        cur.close()
        db.close()
        if res:
            session['res']=u
            return redirect("/")
        return "wrong"
    return render_template("login.html")
@app.route("/logout")
def logout():
    session.pop('res', None)
    return redirect("/login")

@app.route("/other",methods=['GET','POST'])
def other():
    if 'res' not in session:
            return redirect("/login")
    u=session['res']
    db=get_db()
    cur=db.cursor()
    return render_template("other.html")

@app.route("/hist", methods=['GET'])

def hist():
    
    if 'res' not in session:
        return redirect("/login")
    u=session['res']
    db=get_db()
    cur=db.cursor()
    
    cur.execute("SELECT * FROM total WHERE name =%s",(u,))
    res=cur.fetchall()
    cur.close()
    db.close()
    return render_template("hist.html", ans=res)
@app.route("/inc", methods=['POST'])
def inc():
    
    if 'res' not in session:
        return redirect("/login")
    u=session['res']
    a = int(request.form['textfield'])
    b= request.form['textfield4']
    db=get_db()
    cur=db.cursor()  
    cur.execute("SELECT amt FROM total WHERE name=%s ORDER BY id DESC LIMIT 1",(u,))
    res1=cur.fetchone()
    current_amt = res1[0] if res1 else 0
    tot = current_amt + a
    cur.execute(
    "INSERT INTO total (name, amt, reason, val) VALUES (%s, %s, %s, %s)",
    (u, tot, b, a)
)
    db.commit()
    cur.close()
    db.close()
    return redirect("/")


@app.route("/exp", methods=['POST'])
def exp():
    
    if 'res' not in session:
        return redirect("/login")
    u=session['res']
    a = int(request.form['textfield2'])
    b= request.form['textfield5']
    db=get_db()
    cur=db.cursor()  
    cur.execute("SELECT amt FROM total WHERE name=%s ORDER BY id DESC LIMIT 1",(u,))
    res2=cur.fetchone()
    current_amt1 = res2[0] if res2 else 0
    tot = current_amt1 - a
    cur.execute(
    "INSERT INTO total (name, amt, reason, val) VALUES (%s, %s, %s, %s)",
    (u, tot, b, a)
)
    db.commit()
    cur.close()
    db.close()
    return redirect("/")

@app.route("/finc",methods=['POST'])
def finc():
    if 'res' not in session:
        return redirect("/login")
    u=session['res']
    db=get_db()
    cur = db.cursor()
    cur.execute("SELECT amt, reason  FROM total WHERE name = %s ORDER BY id DESC LIMIT 1",(u,))
    res1=cur.fetchone()
    if res1:
        amt, reason = res1
        feed_text = f"{reason}: {amt}"
        cur.execute("INSERT INTO feed (feed) VALUES (%s)", (feed_text,))
        db.commit()
    cur.close()
    db.close()
    return render_template("other.html", res1=res1)
    
@app.route("/feed", methods=['GET'])
def feed():
    db=get_db()
    cur=db.cursor()
    cur.execute("SELECT * FROM feed ORDER BY id DESC LIMIT 5")
    res=cur.fetchall()
    cur.close()
    db.close()
    return render_template("other.html", res=res)

app.run(debug=True)
