function switchTab(tabId, element) {
    const contents = document.querySelectorAll('.tab-content');
    contents.forEach(content => content.classList.add('hidden'));
    
    const target = document.getElementById(tabId);
    if (target) target.classList.remove('hidden');

    document.querySelectorAll('.nav-link').forEach(link => link.classList.remove('active'));
    if (element) {
        element.classList.add('active');
    } else {
        const activeLink = document.querySelector(`a[href="#${tabId}"]`);
        if (activeLink) activeLink.classList.add('active');
    }
}

document.addEventListener('DOMContentLoaded', () => {
    const hash = window.location.hash;
    if (hash && document.querySelector(hash)) {
        switchTab(hash.substring(1));
    } else {
        switchTab('dashboard-view');
    }

    toggleStudentFields();
    updatePrice();
    calculateRealTime(); 

    const currentCals = parseInt(document.getElementById('total-cals-display').innerText) || 0;
    const goalInput = document.getElementById('calorie-goal-input');
    const goal = goalInput ? parseInt(goalInput.value) : 2500;
    const circle = document.getElementById('calorie-circle');
    
    if(circle) {
        const maxOffset = 440;
        const percentage = Math.min(currentCals / goal, 1);
        const newOffset = maxOffset - (maxOffset * percentage);
        circle.style.strokeDashoffset = newOffset;
        if(percentage >= 1) circle.classList.add('text-red-500');
    }
});

function calculateRealTime() {
    const weightVal = document.getElementById('curr-weight').value;
    const heightVal = document.getElementById('curr-height').value;

    const w = weightVal ? parseInt(weightVal) : 0;
    const h = heightVal ? parseInt(heightVal) : 0;

    const ageInput = document.getElementById('curr-age');
    const genderInput = document.getElementById('curr-gender');
    
    const age = ageInput ? parseInt(ageInput.value) : 20;
    const gender = genderInput ? genderInput.value : 'male';

    const bmiDisplay = document.getElementById('bmi-val');
    const bmiText = document.getElementById('bmi-txt');
    const tdeeDisplay = document.getElementById('tdee-val');

    if(document.getElementById('disp-age')) document.getElementById('disp-age').innerText = age;
    if(document.getElementById('disp-gender')) document.getElementById('disp-gender').innerText = gender;

    if (w > 0 && h > 0) {
        const h_meter = h / 100;
        const bmi = (w / (h_meter * h_meter)).toFixed(1);
        bmiDisplay.innerText = bmi;

        if (bmi < 18.5) {
            bmiText.innerText = "Kurus";
            bmiText.className = "text-xs font-bold text-yellow-400 z-10";
        } else if (bmi >= 18.5 && bmi <= 24.9) {
            bmiText.innerText = "Ideal";
            bmiText.className = "text-xs font-bold text-green-400 z-10";
        } else if (bmi >= 25 && bmi <= 29.9) {
            bmiText.innerText = "Gemuk";
            bmiText.className = "text-xs font-bold text-orange-400 z-10";
        } else {
            bmiText.innerText = "Obesitas";
            bmiText.className = "text-xs font-bold text-red-500 z-10";
        }

        let bmr = (10 * w) + (6.25 * h) - (5 * age);
        if (gender === 'male') bmr += 5;
        else bmr -= 161;

        const tdee = Math.round(bmr * 1.2);
        tdeeDisplay.innerText = tdee;
    } else {
        bmiDisplay.innerText = "--";
        bmiText.innerText = "Menunggu Data";
        bmiText.className = "text-xs font-bold text-gray-500 z-10";
        tdeeDisplay.innerText = "--";
    }
}

function updatePrice() {
    const durSelect = document.getElementById('dur-select');
    if(!durSelect) return;
    
    const duration = parseInt(durSelect.value);
    const type = document.querySelector('input[name="plan_type"]:checked').value;
    
    const baseReg = 350000;
    const baseStu = 175000;

    document.getElementById('price-regular').innerText = "Rp " + (baseReg * duration).toLocaleString('id-ID');
    document.getElementById('price-student').innerText = "Rp " + (baseStu * duration).toLocaleString('id-ID');

    let finalPrice = (type === 'student' ? baseStu : baseReg) * duration;
    document.getElementById('total-price').innerText = "Rp " + finalPrice.toLocaleString('id-ID');
}

function showPayment(e) { e.preventDefault(); document.getElementById('payment-overlay').classList.remove('hidden'); }
function closePayment() { document.getElementById('payment-overlay').classList.add('hidden'); }
function finishPayment() { document.getElementById('payment-overlay').classList.add('hidden'); document.querySelector('form[action*="buy_membership"]').submit(); }

function toggleStudentFields() {
    const plan = document.querySelector('input[name="plan_type"]:checked');
    const fields = document.getElementById('student-fields');
    if(plan && fields) {
        if(plan.value === 'student') {
            fields.classList.remove('hidden');
            setTimeout(()=>fields.style.opacity='1',10);
        } else {
            fields.style.opacity='0';
            setTimeout(()=>fields.classList.add('hidden'),500);
        }
    }
}

function openWorkoutDetail(category) {
    document.getElementById('workout-categories').classList.add('hidden');
    document.getElementById('workout-list-view').classList.remove('hidden');
    document.getElementById('back-to-categories').classList.remove('hidden');
    
    document.querySelectorAll('.workout-list-group').forEach(el => el.classList.add('hidden'));
    const target = document.getElementById('list-'+category);
    if(target) target.classList.remove('hidden');
    
    const catInput = document.querySelector('input[name="category_hidden"]');
    if(catInput) catInput.value = category; 
    
    document.getElementById('workout-title').innerText = category.toUpperCase() + " WORKOUT";
}

function showCategories() {
    document.getElementById('workout-categories').classList.remove('hidden');
    document.getElementById('workout-list-view').classList.add('hidden');
    document.getElementById('back-to-categories').classList.add('hidden');
}