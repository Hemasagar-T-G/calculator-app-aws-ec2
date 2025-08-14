#!/bin/bash

# Update and install Apache
yum update -y
yum install -y httpd

# Start and enable Apache
systemctl start httpd
systemctl enable httpd

# Create HTML calculator
cat << 'EOF' > /var/www/html/index.html
<!DOCTYPE html>
<html>
<head>
    <title>Simple Calculator</title>
    <style>
        body { font-family: Arial; max-width: 400px; margin: 0 auto; padding: 20px; }
        input, select, button { padding: 8px; margin: 5px 0; width: 100%; }
        button { background-color: #4CAF50; color: white; border: none; cursor: pointer; }
        .result { margin-top: 20px; font-weight: bold; }
    </style>
</head>
<body>
    <h2>HTML Calculator</h2>
    <input type="number" id="num1" placeholder="First number">
    <select id="operator">
        <option value="add">+</option>
        <option value="subtract">-</option>
        <option value="multiply">*</option>
        <option value="divide">/</option>
    </select>
    <input type="number" id="num2" placeholder="Second number">
    <button onclick="calculate()">Calculate</button>
    <div class="result" id="result"></div>

    <script>
        function calculate() {
            const num1 = parseFloat(document.getElementById('num1').value);
            const num2 = parseFloat(document.getElementById('num2').value);
            const operator = document.getElementById('operator').value;
            let result;
            
            switch(operator) {
                case 'add': result = num1 + num2; break;
                case 'subtract': result = num1 - num2; break;
                case 'multiply': result = num1 * num2; break;
                case 'divide': result = num2 !== 0 ? num1 / num2 : "Cannot divide by zero"; break;
                default: result = "Invalid operation";
            }
            
            document.getElementById('result').innerHTML = `Result: ${result}`;
        }
    </script>
</body>
</html>
EOF

# Set permissions
chown -R apache:apache /var/www/html
chmod -R 755 /var/www/html