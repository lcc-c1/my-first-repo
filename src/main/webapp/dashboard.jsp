<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>仪表盘 - 个人财务管理系统</title>
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Nunito:wght@400;600;700;800&display=swap" rel="stylesheet">
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/style.css">
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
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
                    <a href="${pageContext.request.contextPath}/dashboard" class="nav-link active">
                        <i class="fas fa-fw fa-tachometer-alt"></i> <span>控制面板</span>
                    </a>
                </li>
                <li class="nav-item">
                    <a href="${pageContext.request.contextPath}/expenses" class="nav-link">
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
                <h1 style="font-size: 1.5rem; font-weight: 800; color: #5a5c69;">数据概览</h1>
                <div class="user-info">
                    <span style="color: var(--secondary-color); font-weight: 700;">${sessionScope.user.username}</span>
                    <div class="avatar">
                        ${sessionScope.user.username.substring(0,1).toUpperCase()}
                    </div>
                </div>
            </header>

            <!-- 统计卡片 -->
            <div class="stat-grid">
                <div class="card stat-card">
                    <div class="stat-label">总支出 (本月)</div>
                    <div style="display: flex; justify-content: space-between; align-items: center;">
                        <div class="stat-value">
                            ￥<fmt:formatNumber value="${totalAmount != null ? totalAmount : 0}" pattern="#,##0.00" />
                        </div>
                        <i class="fas fa-calendar fa-2x" style="color: #dddfeb;"></i>
                    </div>
                </div>
                <div class="card stat-card success">
                    <div class="stat-label" style="color: var(--success-color);">最近一笔</div>
                    <div style="display: flex; justify-content: space-between; align-items: center;">
                        <div class="stat-value">￥${recentExpenses[0].amount != null ? recentExpenses[0].amount : '0.00'}</div>
                        <i class="fas fa-dollar-sign fa-2x" style="color: #dddfeb;"></i>
                    </div>
                </div>
                <div class="card stat-card info">
                    <div class="stat-label" style="color: var(--info-color);">记录总数</div>
                    <div style="display: flex; justify-content: space-between; align-items: center;">
                        <div class="stat-value">${recentExpenses.size()}</div>
                        <i class="fas fa-clipboard-list fa-2x" style="color: #dddfeb;"></i>
                    </div>
                </div>
            </div>

            <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(350px, 1fr)); gap: 24px;">
                <!-- 左侧：最近记录 -->
                <div class="card">
                    <h3 class="card-title">
                        <i class="fas fa-history"></i> 最近支出
                    </h3>
                    <div class="data-table-container">
                        <table class="data-table">
                            <thead>
                                <tr>
                                    <th>日期</th>
                                    <th>类别</th>
                                    <th>金额</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="expense" items="${recentExpenses}">
                                    <tr>
                                        <td>${expense.expenseDate}</td>
                                        <td>
                                            <span style="padding: 4px 10px; background: rgba(78, 115, 223, 0.1); color: var(--primary-color); border-radius: 20px; font-size: 0.75rem; font-weight: 700;">
                                                ${expense.category}
                                            </span>
                                        </td>
                                        <td style="font-weight: 700; color: #5a5c69;">￥${expense.amount}</td>
                                    </tr>
                                </c:forEach>
                                <c:if test="${empty recentExpenses}">
                                    <tr><td colspan="3" style="text-align: center; padding: 40px; color: var(--text-muted);">暂无记录</td></tr>
                                </c:if>
                            </tbody>
                        </table>
                    </div>
                    <div style="margin-top: 20px; text-align: right;">
                        <a href="${pageContext.request.contextPath}/expenses" class="btn btn-primary btn-sm" style="font-size: 0.8rem;">
                            查看明细 <i class="fas fa-arrow-right" style="font-size: 0.7rem;"></i>
                        </a>
                    </div>
                </div>

                <!-- 右侧：开销比例 -->
                <div class="card">
                    <h3 class="card-title">
                        <i class="fas fa-chart-pie"></i> 类别占比
                    </h3>
                    <div style="height: 280px; position: relative; margin-top: 10px;">
                        <canvas id="categoryChart"></canvas>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script>
        const ctx = document.getElementById('categoryChart').getContext('2d');
        const data = {
            labels: [
                <c:forEach var="entry" items="${categoryData}" varStatus="status">
                    '${entry.key}'${!status.last ? ',' : ''}
                </c:forEach>
            ],
            datasets: [{
                data: [
                    <c:forEach var="entry" items="${categoryData}" varStatus="status">
                        ${entry.value}${!status.last ? ',' : ''}
                    </c:forEach>
                ],
                backgroundColor: [
                    '#4e73df', '#1cc88a', '#36b9cc', '#f6c23e', '#e74a3b', '#5a5c69', '#858796'
                ],
                borderWidth: 2,
                borderColor: '#ffffff'
            }]
        };

        new Chart(ctx, {
            type: 'doughnut',
            data: data,
            options: {
                responsive: true,
                maintainAspectRatio: false,
                plugins: {
                    legend: {
                        position: 'bottom',
                        labels: {
                            padding: 20,
                            usePointStyle: true,
                            font: { size: 12, family: "'Nunito', sans-serif" }
                        }
                    }
                },
                cutout: '65%'
            }
        });
    </script>
</body>
</html>
