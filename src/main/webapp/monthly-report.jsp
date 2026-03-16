<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>月度统计 - 个人财务管理系统</title>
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
                    <a href="${pageContext.request.contextPath}/dashboard" class="nav-link">
                        <i class="fas fa-fw fa-tachometer-alt"></i> <span>控制面板</span>
                    </a>
                </li>
                <li class="nav-item">
                    <a href="${pageContext.request.contextPath}/expenses" class="nav-link">
                        <i class="fas fa-fw fa-table"></i> <span>收支明细</span>
                    </a>
                </li>
                <li class="nav-item">
                    <a href="${pageContext.request.contextPath}/monthly-report" class="nav-link active">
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
                <h1 style="font-size: 1.5rem; font-weight: 800; color: #5a5c69;">月度支出统计</h1>
                <div class="user-info">
                    <span style="color: var(--secondary-color); font-weight: 700;">${sessionScope.user.username}</span>
                    <div class="avatar">
                        ${sessionScope.user.username.substring(0,1).toUpperCase()}
                    </div>
                </div>
            </header>

            <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(450px, 1fr)); gap: 24px;">
                <!-- 左侧：月度统计表格 -->
                <div class="card">
                    <h3 class="card-title">
                        <i class="fas fa-list-alt"></i> 历史月度汇总
                    </h3>
                    <div class="data-table-container">
                        <table class="data-table">
                            <thead>
                                <tr>
                                    <th>月份</th>
                                    <th style="text-align: right;">总支出金额</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="entry" items="${monthlyStats}">
                                    <tr>
                                        <td style="font-weight: 700; color: #4e73df;">${entry.key}</td>
                                        <td style="text-align: right; font-weight: 800; color: #5a5c69;">
                                            ￥<fmt:formatNumber value="${entry.value}" pattern="#,##0.00" />
                                        </td>
                                    </tr>
                                </c:forEach>
                                <c:if test="${empty monthlyStats}">
                                    <tr><td colspan="2" style="text-align: center; padding: 40px; color: var(--text-muted);">暂无统计数据</td></tr>
                                </c:if>
                            </tbody>
                        </table>
                    </div>
                </div>

                <!-- 右侧：月度趋势图 -->
                <div class="card">
                    <h3 class="card-title">
                        <i class="fas fa-chart-line"></i> 月度消费趋势
                    </h3>
                    <div style="height: 300px; position: relative; margin-top: 10px;">
                        <canvas id="monthlyChart"></canvas>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script>
        const ctx = document.getElementById('monthlyChart').getContext('2d');
        
        // 准备数据
        const labels = [];
        const dataValues = [];
        <c:forEach var="entry" items="${monthlyStats}">
            labels.unshift('${entry.key}');
            dataValues.unshift(${entry.value});
        </c:forEach>

        new Chart(ctx, {
            type: 'bar',
            data: {
                labels: labels,
                datasets: [{
                    label: '月度总支出',
                    data: dataValues,
                    backgroundColor: 'rgba(78, 115, 223, 0.8)',
                    hoverBackgroundColor: 'rgba(78, 115, 223, 1)',
                    borderColor: '#4e73df',
                    borderWidth: 1,
                    borderRadius: 5
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                scales: {
                    y: {
                        beginAtZero: true,
                        ticks: {
                            callback: function(value) {
                                return '￥' + value.toLocaleString();
                            }
                        }
                    }
                },
                plugins: {
                    legend: {
                        display: false
                    },
                    tooltip: {
                        callbacks: {
                            label: function(context) {
                                return '支出: ￥' + context.parsed.y.toLocaleString();
                            }
                        }
                    }
                }
            }
        });
    </script>
</body>
</html>
