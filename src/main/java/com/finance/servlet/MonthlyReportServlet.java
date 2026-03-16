package com.finance.servlet;

import com.finance.dao.ExpenseDAO;
import com.finance.model.User;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.math.BigDecimal;
import java.util.Map;

@WebServlet("/monthly-report")
public class MonthlyReportServlet extends HttpServlet {
    private ExpenseDAO expenseDAO = new ExpenseDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User user = (User) req.getSession().getAttribute("user");
        if (user == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        Map<String, BigDecimal> monthlyStats = expenseDAO.getMonthlyStats(user.getId());
        req.setAttribute("monthlyStats", monthlyStats);
        req.getRequestDispatcher("/monthly-report.jsp").forward(req, resp);
    }
}
