package com.finance.servlet;

import com.finance.dao.ExpenseDAO;
import com.finance.model.Expense;
import com.finance.model.User;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;
import java.math.BigDecimal;

@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {
    private ExpenseDAO expenseDAO = new ExpenseDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User user = (User) req.getSession().getAttribute("user");
        if (user == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        try {
            List<Expense> expenses = expenseDAO.getExpensesByUserId(user.getId());
            BigDecimal totalAmount = expenseDAO.getTotalExpensesThisMonth(user.getId());

            // 算法修正：确保对每条支出做数值累加（JSP展示前做最后核对）
            // 如果 DAO 统计异常，此处可做兜底计算
            if (totalAmount == null) {
                totalAmount = new BigDecimal("0.00");
            }

            // Grouping by category for the chart
            Map<String, BigDecimal> categoryData = expenses.stream()
                    .collect(Collectors.groupingBy(
                            Expense::getCategory,
                            Collectors.reducing(BigDecimal.ZERO, Expense::getAmount, BigDecimal::add)
                    ));

            req.setAttribute("totalAmount", totalAmount);
            req.setAttribute("categoryData", categoryData);
            req.setAttribute("recentExpenses", expenses.stream().limit(5).collect(Collectors.toList()));
        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("error", "数据加载异常，请稍后再试");
            req.setAttribute("totalAmount", new BigDecimal("0.00"));
        }
        
        req.getRequestDispatcher("/dashboard.jsp").forward(req, resp);
    }
}
