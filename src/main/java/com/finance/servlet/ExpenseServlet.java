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
import java.math.BigDecimal;
import java.sql.Date;
import java.util.List;

@WebServlet("/expenses/*")
public class ExpenseServlet extends HttpServlet {
    private ExpenseDAO expenseDAO = new ExpenseDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getPathInfo();
        User user = (User) req.getSession().getAttribute("user");
        
        if (action == null || action.equals("/")) {
            List<Expense> expenses = expenseDAO.getExpensesByUserId(user.getId());
            req.setAttribute("expenses", expenses);
            req.getRequestDispatcher("/expenses.jsp").forward(req, resp);
        } else if (action.equals("/delete")) {
            int id = Integer.parseInt(req.getParameter("id"));
            expenseDAO.deleteExpense(id, user.getId());
            resp.sendRedirect(req.getContextPath() + "/expenses");
        } else if (action.equals("/edit")) {
            int id = Integer.parseInt(req.getParameter("id"));
            Expense expense = expenseDAO.getExpenseById(id, user.getId());
            req.setAttribute("expense", expense);
            req.getRequestDispatcher("/expense-form.jsp").forward(req, resp);
        } else if (action.equals("/new")) {
            req.getRequestDispatcher("/expense-form.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        User user = (User) req.getSession().getAttribute("user");
        String idStr = req.getParameter("id");
        String amountStr = req.getParameter("amount");
        String category = req.getParameter("category");
        String dateStr = req.getParameter("expense_date");
        String description = req.getParameter("description");

        Expense expense = new Expense();
        expense.setUserId(user.getId());
        expense.setAmount(new BigDecimal(amountStr));
        expense.setCategory(category);
        expense.setExpenseDate(Date.valueOf(dateStr));
        expense.setDescription(description);

        if (idStr != null && !idStr.isEmpty()) {
            expense.setId(Integer.parseInt(idStr));
            expenseDAO.updateExpense(expense);
        } else {
            expenseDAO.addExpense(expense);
        }

        resp.sendRedirect(req.getContextPath() + "/expenses");
    }
}
