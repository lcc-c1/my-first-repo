<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>收支明细 - 个人财务管理系统</title>
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Nunito:wght@400;600;700;800&display=swap" rel="stylesheet">
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/style.css">
</head>
<body>
    <div class="layout-container">
        <!-- 侧边栏 -->
        <div class="sidebar">
            <div class="sidebar-logo">
                <i class="fas fa-wallet"></i>
                <span>财务助手</span>
            </div>
            <ul class="sidebar-nav">
                <li class="nav-item">
                    <a href="${pageContext.request.contextPath}/dashboard" class="nav-link">
                        <i class="fas fa-fw fa-tachometer-alt"></i> <span>控制面板</span>
                    </a>
                </li>
                <li class="nav-item">
                    <a href="${pageContext.request.contextPath}/expenses" class="nav-link active">
                        <i class="fas fa-fw fa-table"></i> <span>收支明细</span>
                    </a>
                </li>
                <li class="nav-item">
                    <a href="${pageContext.request.contextPath}/monthly-report" class="nav-link">
                        <i class="fas fa-fw fa-chart-bar"></i> <span>月度统计</span>
                    </a>
                </li>
                <li class="nav-item" style="margin-top: 40px; border-top: 1px solid rgba(255,255,255,0.1); padding-top: 20px;">
                    <a href="${pageContext.request.contextPath}/logout" class="nav-link">
                        <i class="fas fa-fw fa-sign-out-alt"></i> <span>安全退出</span>
                    </a>
                </li>
            </ul>
        </div>

        <!-- 主内容区 -->
        <div class="main-content">
            <header class="top-header">
                <h1 style="font-size: 1.5rem; font-weight: 800; color: #5a5c69;">收支明细</h1>
                <div class="user-info">
                    <a href="${pageContext.request.contextPath}/expenses/new" class="btn btn-primary">
                        <i class="fas fa-plus"></i> <span>新增记录</span>
                    </a>
                    <div class="avatar" style="margin-left: 15px;">
                        ${sessionScope.user.username.substring(0,1).toUpperCase()}
                    </div>
                </div>
            </header>

            <div class="card">
                <div class="card-title">
                    <i class="fas fa-list"></i> 全部交易记录
                </div>
                <div class="data-table-container">
                    <table class="data-table">
                        <thead>
                            <tr>
                                <th>日期</th>
                                <th>类别</th>
                                <th>金额</th>
                                <th>描述</th>
                                <th style="text-align: center;">操作</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="expense" items="${expenses}">
                                <tr>
                                    <td>${expense.expenseDate}</td>
                                    <td>
                                        <span style="padding: 4px 12px; background: rgba(78, 115, 223, 0.1); color: var(--primary-color); border-radius: 20px; font-size: 0.75rem; font-weight: 700;">
                                            ${expense.category}
                                        </span>
                                    </td>
                                    <td style="font-weight: 700; color: #5a5c69;">￥${expense.amount}</td>
                                    <td style="color: #858796; font-size: 0.9rem;">${expense.description}</td>
                                    <td style="text-align: center;">
                                        <div style="display: flex; gap: 8px; justify-content: center;">
                                            <a href="${pageContext.request.contextPath}/expenses/edit?id=${expense.id}" class="btn btn-success" style="padding: 5px 10px; font-size: 0.75rem;" title="编辑">
                                                <i class="fas fa-edit"></i>
                                            </a>
                                            <a href="${pageContext.request.contextPath}/expenses/delete?id=${expense.id}" class="btn btn-danger" style="padding: 5px 10px; font-size: 0.75rem;" title="删除" onclick="return confirm('确定要删除这条记录吗?')">
                                                <i class="fas fa-trash"></i>
                                            </a>
                                        </div>
                                    </td>
                                </tr>
                            </c:forEach>
                            <c:if test="${empty expenses}">
                                <tr>
                                    <td colspan="5" style="text-align: center; padding: 60px; color: var(--text-muted);">
                                        <i class="fas fa-folder-open" style="font-size: 3rem; display: block; margin-bottom: 15px; opacity: 0.1;"></i>
                                        暂无任何收支记录
                                    </td>
                                </tr>
                            </c:if>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>
</body>
</html>
