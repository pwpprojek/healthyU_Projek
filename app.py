from flask import Flask, render_template, request, redirect, url_for, session, flash
from functools import wraps
from datetime import date
import config
import models 
app = Flask(__name__)
app.secret_key = config.SECRET_KEY

def login_required(f):
    @wraps(f)
    def decorated_function(*args, **kwargs):
        if 'user_id' not in session:
            flash('Silakan login terlebih dahulu.', 'warning')
            return redirect(url_for('login'))
        return f(*args, **kwargs)
    return decorated_function

@app.route('/')
def landing():
    if 'user_id' in session:
        return redirect(url_for('dashboard'))
    return render_template('landing.html')

@app.route('/login', methods=['GET', 'POST'])
def login():
    if request.method == 'POST':
        email = request.form['email']
        password = request.form['password']

        user = models.get_user_by_email(email)
        
        if user and user['password'] == password:
            session['user_id'] = user['id']
            session['name'] = user['name']
            return redirect(url_for('dashboard'))
        else:
            flash('Email atau Password salah!', 'error')
    return render_template('auth/login.html')

@app.route('/register', methods=['GET', 'POST'])
def register():
    if request.method == 'POST':
        try:
            models.create_user(
                request.form['name'],
                request.form['email'],
                request.form['password'],
                request.form.get('gender', 'L'),
                request.form.get('age', 20)
            )
            flash('Registrasi berhasil! Program latihan default telah ditambahkan.', 'success')
            return redirect(url_for('login'))
        except Exception as e:
            flash(f'Gagal daftar: {e}', 'error')
    return render_template('auth/register.html')

@app.route('/dashboard')
@login_required
def dashboard():
    uid = session['user_id']

    user = models.get_user_by_id(uid)
    data = models.get_dashboard_data(uid)

    total_cals = sum(f['calories'] for f in data['foods']) if data['foods'] else 0
    days_left = (data['membership']['end_date'] - date.today()).days if data['membership'] else 0

    workouts = {'upper':[], 'lower':[], 'core':[], 'arms':[]}
    for w in data['workouts']:
        if w['category'] in workouts:
            workouts[w['category']].append(w)

    return render_template('dashboard/index.html', 
                           user=user, 
                           daily=data['daily'], 
                           foods=data['foods'], 
                           total_cals=total_cals, 
                           membership=data['membership'], 
                           days_left=days_left, 
                           weekly=data['weekly'], 
                           workouts=workouts,
                           history=data['history'])

@app.route('/update_daily', methods=['POST'])
@login_required
def update_daily():
    models.update_daily_log(
        session['user_id'],
        int(request.form.get('steps') or 0),
        float(request.form.get('weight') or 0),
        float(request.form.get('height') or 0),
        request.form.get('age'),
        request.form.get('gender')
    )
    flash('Data berhasil diperbarui.', 'success')
    return redirect(url_for('dashboard') + '#dashboard-view')

@app.route('/add_food', methods=['POST'])
@login_required
def add_food():
    models.add_food_log(session['user_id'], request.form['food_name'], request.form['food_cals'])
    return redirect(url_for('dashboard') + '#nutrition-view')

@app.route('/delete_food/<int:id>')
@login_required
def delete_food(id):
    models.delete_data('food_logs', id, session['user_id'])
    return redirect(url_for('dashboard') + '#nutrition-view')

@app.route('/update_schedule', methods=['POST'])
@login_required
def update_schedule():
    updates = {}
    for key, val in request.form.items():
        if key.startswith('focus_'):
            updates[key.split('_')[1]] = val
    models.update_weekly_plan(session['user_id'], updates)
    return redirect(url_for('dashboard') + '#planning-view')

@app.route('/add_workout', methods=['POST'])
@login_required
def add_workout():
    models.add_workout_log(session['user_id'], request.form['category'], request.form['name'], request.form['sets'])
    return redirect(url_for('dashboard') + '#planning-view')

@app.route('/delete_workout/<int:id>')
@login_required
def delete_workout(id):
    models.delete_data('user_workouts', id, session['user_id'])
    return redirect(url_for('dashboard') + '#planning-view')

@app.route('/buy_membership', methods=['POST'])
@login_required
def buy_membership():
    models.buy_membership_plan(session['user_id'], request.form['plan_type'], int(request.form['duration']))
    return redirect(url_for('dashboard') + '#membership-view')

@app.route('/logout')
def logout():
    session.clear()
    return redirect(url_for('landing'))

if __name__ == '__main__':
    app.run(debug=True)