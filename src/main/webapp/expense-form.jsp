<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${expense != null ? '编辑记录' : '新增记录'} - 个人财务管理系统</title>
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Nunito:wght@400;600;700;800&display=swap" rel="stylesheet">
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/style.css">
    <style>
        .form-label {
            display: block;
            margin-bottom: 8px;
            font-weight: 700;
            color: #5a5c69;
            font-size: 0.9rem;
        }
        .form-select {
            width: 100%;
            padding: 12px 15px;
            border: 1px solid var(--input-border);
            border-radius: 8px;
            font-size: 14px;
            outline: none;
            background: #fff;
            transition: all 0.3s;
        }
        .form-select:focus {
            border-color: var(--primary-color);
            box-shadow: 0 0 0 0.2rem rgba(78, 115, 223, 0.25);
        }
        .form-textarea {
            width: 100%;
            padding: 12px 15px;
            border: 1px solid var(--input-border);
            border-radius: 8px;
            font-size: 14px;
            outline: none;
            resize: none;
            transition: all 0.3s;
        }
        .form-textarea:focus {
            border-color: var(--primary-color);
            box-shadow: 0 0 0 0.2rem rgba(78, 115, 223, 0.25);
        }
    </style>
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
                <h1 style="font-size: 1.5rem; font-weight: 800; color: #5a5c69;">
                    ${expense != null ? '编辑记录' : '新增记录'}
                </h1>
                <div class="user-info">
                    <a href="${pageContext.request.contextPath}/expenses" class="btn" style="background: #f8f9fc; color: #4e73df; border: 1px solid #e3e6f0;">
                        <i class="fas fa-arrow-left"></i> 返回列表
                    </a>
                    <div class="avatar" style="margin-left: 15px;">
                        ${sessionScope.user.username.substring(0,1).toUpperCase()}
                    </div>
                </div>
            </header>

            <div class="card" style="max-width: 700px; margin: 0 auto; padding: 40px;">
                <form action="${pageContext.request.contextPath}/expenses" method="post">
                    <input type="hidden" name="id" value="${expense.id}">
                    
                    <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 24px;">
                        <div class="form-group">
                            <label class="form-label" for="amount">支出金额 (￥)</label>
                            <input type="number" step="0.01" id="amount" name="amount" class="form-input" value="${expense.amount}" placeholder="0.00" required>
                        </div>
                        
                        <div class="form-group">
                            <label class="form-label" for="category">分类标签</label>
                            <select id="category" name="category" class="form-select" required>
                                <option value="餐饮" ${expense.category == '餐饮' ? 'selected' : ''}>🍔 餐饮</option>
                                <option value="购物" ${expense.category == '购物' ? 'selected' : ''}>🛍️ 购物</option>
                                <option value="交通" ${expense.category == '交通' ? 'selected' : ''}>🚗 交通</option>
                                <option value="娱乐" ${expense.category == '娱乐' ? 'selected' : ''}>🎮 娱乐</option>
                                <option value="住房" ${expense.category == '住房' ? 'selected' : ''}>🏠 住房</option>
                                <option value="医疗" ${expense.category == '医疗' ? 'selected' : ''}>🏥 医疗</option>
                                <option value="其他" ${expense.category == '其他' ? 'selected' : ''}>📦 其他</option>
                            </select>
                        </div>
                    </div>

                    <div class="form-group">
                        <label class="form-label" for="expense_date">交易日期</label>
                        <input type="date" id="expense_date" name="expense_date" class="form-input" value="${expense.expenseDate}" required>
                    </div>

                    <div class="form-group">
                        <label class="form-label" for="description">备注说明</label>
                        <textarea id="description" name="description" class="form-textarea" rows="4" placeholder="写点备注吧...">${expense.description}</textarea>
                    </div>

                    <div style="display: flex; gap: 15px; margin-top: 30px;">
                        <button type="submit" class="btn btn-primary" style="flex: 2; justify-content: center; padding: 14px;">
                            <i class="fas fa-save"></i> 保存记录
                        </button>
                        <a href="${pageContext.request.contextPath}/expenses" class="btn" style="flex: 1; justify-content: center; background: #f8f9fc; color: #858796; border: 1px solid #e3e6f0;">
                            取消
                        </a>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <script>
        // 自动设置今天日期
        if (!document.getElementById('expense_date').value) {
            const today = new Date().toISOString().split('T')[0];
            document.getElementById('expense_date').value = today;
        }
    </script>
</body>
</html>
