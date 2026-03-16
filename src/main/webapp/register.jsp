<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>用户注册 - 个人财务管理系统</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/style.css">
</head>
<body>
    <div class="auth-wrapper">
        <div class="auth-card">
            <h1 class="auth-title">用户注册</h1>
            
            <% if (request.getAttribute("error") != null) { %>
                <div style="color: #f72585; font-size: 14px; margin-bottom: 20px; text-align: center; background: #fff0f5; padding: 10px; border-radius: 4px;">
                    <%= request.getAttribute("error") %>
                </div>
            <% } %>

            <form action="${pageContext.request.contextPath}/register" method="post" id="regForm">
                <div class="form-group">
                    <input type="text" name="username" class="form-input" placeholder="用户名" required>
                </div>
                
                <div class="form-group">
                    <input type="email" name="email" class="form-input" placeholder="电子邮箱" required>
                </div>
                
                <div class="form-group">
                    <input type="password" id="password" name="password" class="form-input" placeholder="密码" required>
                </div>
                
                <div class="form-group">
                    <input type="password" id="confirm_password" name="confirm_password" class="form-input" placeholder="确认密码" required>
                </div>

                <button type="submit" class="auth-btn">立即注册</button>
            </form>

            <div class="auth-footer" style="justify-content: center;">
                <span style="color: var(--secondary-color); font-size: 14px; margin-right: 5px;">已有账号?</span>
                <a href="${pageContext.request.contextPath}/login" class="auth-link">立即登录</a>
            </div>
        </div>
    </div>

    <script>
        document.getElementById('regForm').onsubmit = function() {
            var pass = document.getElementById('password').value;
            var confirm = document.getElementById('confirm_password').value;
            if (pass !== confirm) {
                alert('两次输入的密码不一致');
                return false;
            }
            return true;
        };
    </script>
</body>
</html>
