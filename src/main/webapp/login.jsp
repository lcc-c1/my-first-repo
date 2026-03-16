<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>用户登录 - 个人财务管理系统</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/style.css">
</head>
<body>
    <div class="auth-wrapper">
        <div class="auth-card">
            <h1 class="auth-title">用户登录</h1>
            
            <% if (request.getAttribute("error") != null) { %>
                <div style="color: #f72585; font-size: 14px; margin-bottom: 20px; text-align: center; background: #fff0f5; padding: 10px; border-radius: 4px;">
                    <%= request.getAttribute("error") %>
                </div>
            <% } %>
            
            <% if (request.getParameter("msg") != null && request.getParameter("msg").equals("success")) { %>
                <div style="color: #2ecc71; font-size: 14px; margin-bottom: 20px; text-align: center; background: #e8f5e9; padding: 10px; border-radius: 4px;">
                    注册成功，请登录
                </div>
            <% } %>

            <form action="${pageContext.request.contextPath}/login" method="post">
                <div class="form-group">
                    <input type="text" name="username" class="form-input" placeholder="用户名" required>
                </div>
                
                <div class="form-group">
                    <input type="password" name="password" class="form-input" placeholder="密码" required>
                </div>

                <div class="auth-actions">
                    <label class="checkbox-group">
                        <input type="checkbox" name="remember"> 自动登录
                    </label>
                    <a href="#" class="auth-link">忘记密码?</a>
                </div>

                <button type="submit" class="auth-btn">登录</button>
            </form>

            <div class="auth-footer">
                <a href="${pageContext.request.contextPath}/register" class="auth-link">立即注册</a>
            </div>
        </div>
    </div>
</body>
</html>
