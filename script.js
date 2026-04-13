let displayValue = '0';
let firstOperand = null;
let waitingForSecondOperand = false;
let currentOperator = null;
let history = [];

function updateDisplay() {
    const display = document.getElementById('result');
    display.innerText = displayValue.replace('.', ',');
}

function appendNumber(number) {
    if (waitingForSecondOperand) {
        displayValue = number;
        waitingForSecondOperand = false;
    } else {
        displayValue = displayValue === '0' ? number : displayValue + number;
    }
    updateDisplay();
}

function appendDecimal() {
    if (waitingForSecondOperand) {
        displayValue = '0.';
        waitingForSecondOperand = false;
        updateDisplay();
        return;
    }
    if (!displayValue.includes('.')) {
        displayValue += '.';
        updateDisplay();
    }
}

function clearCalculator() {
    displayValue = '0';
    firstOperand = null;
    waitingForSecondOperand = false;
    currentOperator = null;
    updateDisplay();
}

function clearEntry() {
    displayValue = '0';
    updateDisplay();
}

function backspace() {
    if (waitingForSecondOperand) {
        waitingForSecondOperand = false;
    }
    
    if (displayValue.length > 1) {
        displayValue = displayValue.slice(0, -1);
        if (displayValue === '-' || displayValue === 'Lỗi') {
            displayValue = '0';
        }
    } else {
        displayValue = '0';
    }
    updateDisplay();
}

function setOperator(nextOperator) {
    const inputValue = parseFloat(displayValue);

    if (currentOperator && waitingForSecondOperand) {
        currentOperator = nextOperator;
        return;
    }

    if (firstOperand === null && !isNaN(inputValue)) {
        firstOperand = inputValue;
    } else if (currentOperator) {
        const result = performCalculation(firstOperand, inputValue, currentOperator);
        displayValue = String(parseFloat(result.toFixed(10)));
        firstOperand = result;
    }

    waitingForSecondOperand = true;
    currentOperator = nextOperator;
    updateDisplay();
}

function performCalculation(first, second, operator) {
    if (operator === '+') return first + second;
    if (operator === '-') return first - second;
    if (operator === '*') return first * second;
    if (operator === '/') {
        if (second === 0) {
            alert('Không thể chia cho 0');
            return 0; // return 0 when divide by 0 to avoid Infinity breaking the app
        }
        return first / second;
    }
    return second;
}

function calculate() {
    if (currentOperator === null || waitingForSecondOperand) {
        return;
    }
    const inputValue = parseFloat(displayValue);
    const result = performCalculation(firstOperand, inputValue, currentOperator);
    
    appendHistory(`${firstOperand} ${currentOperator} ${inputValue}`, result);
    
    displayValue = String(parseFloat(result.toFixed(10)));
    firstOperand = null;
    currentOperator = null;
    waitingForSecondOperand = true;
    updateDisplay();
}

function appendHistory(expr, res) {
    history.push({ expression: expr, result: String(parseFloat(res.toFixed(10))).replace('.', ',') });
    updateHistoryUI();
}

function square() {
    let val = parseFloat(displayValue);
    if (isNaN(val)) return;
    let res = val * val;
    appendHistory(`${val}²`, res);
    displayValue = String(parseFloat(res.toFixed(10)));
    
    firstOperand = null;
    currentOperator = null;
    waitingForSecondOperand = true;
    updateDisplay();
}

function squareRoot() {
    let val = parseFloat(displayValue);
    if (isNaN(val) || val < 0) {
        alert('Không thể tính căn bậc 2 của số âm');
        return;
    }
    let res = Math.sqrt(val);
    appendHistory(`√(${val})`, res);
    displayValue = String(parseFloat(res.toFixed(10)));
    
    firstOperand = null;
    currentOperator = null;
    waitingForSecondOperand = true;
    updateDisplay();
}

function percent() {
    let val = parseFloat(displayValue);
    if (isNaN(val)) return;
    let res = val / 100;
    appendHistory(`${val}%`, res);
    displayValue = String(parseFloat(res.toFixed(10)));
    firstOperand = null;
    currentOperator = null;
    waitingForSecondOperand = true;
    updateDisplay();
}

function reciprocal() {
    let val = parseFloat(displayValue);
    if (isNaN(val) || val === 0) {
        alert('Không thể chia cho 0');
        return;
    }
    let res = 1 / val;
    appendHistory(`1/(${val})`, res);
    displayValue = String(parseFloat(res.toFixed(10)));
    firstOperand = null;
    currentOperator = null;
    waitingForSecondOperand = true;
    updateDisplay();
}

function toggleSign() {
    if (displayValue !== '0' && displayValue !== 'Lỗi') {
        if (displayValue.startsWith('-')) {
            displayValue = displayValue.slice(1);
        } else {
            displayValue = '-' + displayValue;
        }
        updateDisplay();
    }
}

let memory = 0;
function memoryAdd() { memory += parseFloat(displayValue) || 0; }
function memorySubtract() { memory -= parseFloat(displayValue) || 0; }
function memorySave() { memory = parseFloat(displayValue) || 0; }

function toggleHistory() {
    const panel = document.getElementById('historyPanel');
    if (panel.style.display === 'none' || panel.style.display === '') {
        panel.style.display = 'flex';
        updateHistoryUI();
    } else {
        panel.style.display = 'none';
    }
}

function clearHistory() {
    history = [];
    updateHistoryUI();
}

function updateHistoryUI() {
    const historyContent = document.getElementById('historyContent');
    if (!historyContent) return;
    historyContent.innerHTML = '';
    
    if (history.length === 0) {
        historyContent.innerHTML = '<div style="text-align: center; color: #777; margin-top: 20px;">Chưa có lịch sử</div>';
        return;
    }
    
    history.slice().reverse().forEach(item => {
        const div = document.createElement('div');
        div.className = 'history-item';
        div.innerHTML = `<div class="history-expr">${item.expression.replace(/\./g, ',')} =</div><div class="history-res">${item.result}</div>`;
        historyContent.appendChild(div);
    });
}

// Khởi tạo hiển thị ban đầu
updateDisplay();
