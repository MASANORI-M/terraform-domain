#!/bin/bash

# システムの更新
yum update -y

# Apache HTTP Serverのインストール
yum install -y httpd

# Apacheの起動と自動起動設定
systemctl start httpd
systemctl enable httpd

# 簡単なHTMLページの作成
cat > /var/www/html/index.html << 'EOF'
<!DOCTYPE html>
<html>
<head>
    <title>Welcome to ${project_name}</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 40px;
            background-color: #f4f4f4;
        }
        .container {
            background-color: white;
            padding: 20px;
            border-radius: 5px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }
        h1 {
            color: #333;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>Welcome to ${project_name}!</h1>
        <p>This is a sample web page served by Apache HTTP Server.</p>
        <p>Instance ID: $(curl -s http://169.254.169.254/latest/meta-data/instance-id)</p>
        <p>Availability Zone: $(curl -s http://169.254.169.254/latest/meta-data/placement/availability-zone)</p>
    </div>
</body>
</html>
EOF

# Apacheの設定でSELinuxを無効化（必要に応じて）
setsebool -P httpd_can_network_connect 1
