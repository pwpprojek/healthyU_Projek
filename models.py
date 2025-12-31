import mysql.connector
from datetime import date, timedelta
from config import DB_CONFIG

def get_db_connection():
    return mysql.connector.connect(**DB_CONFIG)

def get_user_by_email(email):
    conn = get_db_connection()
    cursor = conn.cursor(dictionary=True)
    cursor.execute("SELECT * FROM users WHERE email = %s", (email,))
    user = cursor.fetchone()
    cursor.close()
    conn.close()
    return user

def get_user_by_id(user_id):
    conn = get_db_connection()
    cursor = conn.cursor(dictionary=True)
    cursor.execute("SELECT * FROM users WHERE id = %s", (user_id,))
    user = cursor.fetchone()
    cursor.close()
    conn.close()
    return user

def create_user(name, email, password, gender, age):
    conn = get_db_connection()
    cursor = conn.cursor()
    cursor.execute("INSERT INTO users (name, email, password, role, gender, age) VALUES (%s, %s, %s, 'student', %s, %s)", 
                   (name, email, password, gender, age))
    user_id = cursor.lastrowid

    _create_default_workouts(cursor, user_id)
    _create_default_weekly_plan(cursor, user_id)
    
    conn.commit()
    cursor.close()
    conn.close()
    return user_id

def _create_default_workouts(cursor, user_id):
    defaults = [
        ('upper', 'Push Up', '3 Set x 12 Reps'),
        ('upper', 'Dumbbell Shoulder Press', '3 Set x 10 Reps'),
        ('upper', 'Lat Pulldown', '3 Set x 12 Reps'),
        ('upper', 'Chest Press', '3 Set x 10 Reps'),
        ('lower', 'Bodyweight Squat', '4 Set x 15 Reps'),
        ('lower', 'Lunge', '3 Set x 12 Reps / Kaki'),
        ('lower', 'Leg Press', '3 Set x 10 Reps'),
        ('lower', 'Calf Raises', '3 Set x 15 Reps'),
        ('core', 'Plank', '3 Set x 45-60 Detik'),
        ('core', 'Sit Up', '3 Set x 15 Reps'),
        ('core', 'Russian Twist', '3 Set x 20 Reps'),
        ('core', 'Leg Raises', '3 Set x 10 Reps'),
        ('arms', 'Bicep Curl', '3 Set x 12 Reps'),
        ('arms', 'Tricep Dips', '3 Set x 12 Reps'),
        ('arms', 'Hammer Curl', '3 Set x 10 Reps'),
        ('arms', 'Tricep Extension', '3 Set x 12 Reps')
    ]
    for cat, name, sets in defaults:
        cursor.execute("INSERT INTO user_workouts (user_id, category, exercise_name, sets_reps) VALUES (%s, %s, %s, %s)", 
                       (user_id, cat, name, sets))

def _create_default_weekly_plan(cursor, user_id):
    weekly_template = [
        ('Senin', 'Upper Body'), ('Selasa', 'Lower Body'), ('Rabu', 'Rest & Recovery'),
        ('Kamis', 'Upper Body'), ('Jumat', 'Lower Body'), ('Sabtu', 'Core & Arms'), ('Minggu', 'Rest')
    ]
    for day, focus in weekly_template:
        cursor.execute("INSERT INTO weekly_plans (user_id, day_name, focus_area) VALUES (%s, %s, %s)", (user_id, day, focus))

def get_dashboard_data(user_id):
    conn = get_db_connection()
    cursor = conn.cursor(dictionary=True)
    today = date.today()

    cursor.execute("SELECT * FROM daily_logs WHERE user_id=%s AND log_date=%s", (user_id, today))
    daily = cursor.fetchone()

    cursor.execute("SELECT * FROM food_logs WHERE user_id=%s AND log_date=%s ORDER BY id DESC", (user_id, today))
    foods = cursor.fetchall()

    cursor.execute("SELECT * FROM memberships WHERE user_id=%s AND status='active' AND end_date >= %s", (user_id, today))
    membership = cursor.fetchone()

    cursor.execute("SELECT * FROM weekly_plans WHERE user_id=%s", (user_id,))
    weekly = cursor.fetchall()

    cursor.execute("SELECT * FROM user_workouts WHERE user_id=%s", (user_id,))
    workouts_raw = cursor.fetchall()

    cursor.execute("SELECT * FROM step_logs WHERE user_id=%s ORDER BY created_at DESC LIMIT 10", (user_id,))
    history = cursor.fetchall()

    conn.close()
    
    return {
        'daily': daily,
        'foods': foods,
        'membership': membership,
        'weekly': weekly,
        'workouts': workouts_raw,
        'history': history
    }

def update_daily_log(user_id, steps, weight, height, age, gender):
    conn = get_db_connection()
    cursor = conn.cursor(dictionary=True)
    today = date.today()

    if age and gender:
        cursor.execute("UPDATE users SET age=%s, gender=%s WHERE id=%s", (age, gender, user_id))

    cursor.execute("SELECT * FROM daily_logs WHERE user_id=%s AND log_date=%s", (user_id, today))
    existing = cursor.fetchone()

    if existing:
        new_steps = existing['steps'] + steps
        w = weight if weight > 0 else existing['weight']
        h = height if height > 0 else existing['height']
        cursor.execute("UPDATE daily_logs SET steps=%s, weight=%s, height=%s WHERE id=%s", (new_steps, w, h, existing['id']))
    else:
        cursor.execute("INSERT INTO daily_logs (user_id, weight, height, steps, log_date) VALUES (%s, %s, %s, %s, %s)", 
                       (user_id, weight, height, steps, today))

    if steps > 0:
        cursor.execute("INSERT INTO step_logs (user_id, steps) VALUES (%s, %s)", (user_id, steps))

    conn.commit()
    conn.close()

def add_food_log(user_id, name, cals):
    conn = get_db_connection()
    cursor = conn.cursor()
    cursor.execute("INSERT INTO food_logs (user_id, food_name, calories, log_date) VALUES (%s,%s,%s,%s)", 
                   (user_id, name, cals, date.today()))
    conn.commit()
    conn.close()

def delete_data(table, item_id, user_id):
    conn = get_db_connection()
    cursor = conn.cursor()
    allowed_tables = ['food_logs', 'user_workouts']
    if table in allowed_tables:
        query = f"DELETE FROM {table} WHERE id=%s AND user_id=%s"
        cursor.execute(query, (item_id, user_id))
        conn.commit()
    conn.close()

def update_weekly_plan(user_id, updates):
    conn = get_db_connection()
    cursor = conn.cursor()
    for pid, focus in updates.items():
        cursor.execute("UPDATE weekly_plans SET focus_area=%s WHERE id=%s AND user_id=%s", (focus, pid, user_id))
    conn.commit()
    conn.close()

def add_workout_log(user_id, category, name, sets):
    conn = get_db_connection()
    cursor = conn.cursor()
    cursor.execute("INSERT INTO user_workouts (user_id, category, exercise_name, sets_reps) VALUES (%s,%s,%s,%s)",
                   (user_id, category, name, sets))
    conn.commit()
    conn.close()

def buy_membership_plan(user_id, plan_type, duration):
    conn = get_db_connection()
    cursor = conn.cursor()
    end_date = date.today() + timedelta(days=duration*30)
    cursor.execute("UPDATE memberships SET status='inactive' WHERE user_id=%s", (user_id,))
    cursor.execute("INSERT INTO memberships (user_id, plan_type, duration_months, status, start_date, end_date) VALUES (%s,%s,%s,'active',%s,%s)",
                   (user_id, plan_type, duration, date.today(), end_date))
    conn.commit()
    conn.close()