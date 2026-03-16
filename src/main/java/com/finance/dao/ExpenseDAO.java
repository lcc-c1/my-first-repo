package com.finance.dao;

import com.finance.model.Expense;
import com.finance.util.DBUtils;
import java.math.BigDecimal;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

public class ExpenseDAO {
    public boolean addExpense(Expense expense) {
        String sql = "INSERT INTO expenses (user_id, amount, category, expense_date, description) VALUES (?, ?, ?, ?, ?)";
        try (Connection conn = DBUtils.getConnection()) {
            conn.setAutoCommit(false); // 开启事务
            try (PreparedStatement pstmt = conn.prepareStatement(sql)) {
                // 1. 确认金额字段正确保存（强制 Scale 为 2）
                BigDecimal amount = expense.getAmount().setScale(2, BigDecimal.ROUND_HALF_UP);
                pstmt.setInt(1, expense.getUserId());
                pstmt.setBigDecimal(2, amount);
                pstmt.setString(3, expense.getCategory());
                pstmt.setDate(4, expense.getExpenseDate());
                pstmt.setString(5, expense.getDescription());
                
                int affectedRows = pstmt.executeUpdate();
                if (affectedRows > 0) {
                    conn.commit(); // 2. 事务一致性：确保支付记录成功后提交
                    return true;
                } else {
                    conn.rollback();
                    return false;
                }
            } catch (SQLException e) {
                conn.rollback();
                throw e;
            }
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public List<Expense> getExpensesByUserId(int userId) {
        List<Expense> expenses = new ArrayList<>();
        String sql = "SELECT * FROM expenses WHERE user_id = ? ORDER BY expense_date DESC";
        try (Connection conn = DBUtils.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, userId);
            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    expenses.add(mapResultSetToExpense(rs));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return expenses;
    }

    public boolean updateExpense(Expense expense) {
        String sql = "UPDATE expenses SET amount = ?, category = ?, expense_date = ?, description = ? WHERE id = ? AND user_id = ?";
        try (Connection conn = DBUtils.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setBigDecimal(1, expense.getAmount());
            pstmt.setString(2, expense.getCategory());
            pstmt.setDate(3, expense.getExpenseDate());
            pstmt.setString(4, expense.getDescription());
            pstmt.setInt(5, expense.getId());
            pstmt.setInt(6, expense.getUserId());
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean deleteExpense(int id, int userId) {
        String sql = "DELETE FROM expenses WHERE id = ? AND user_id = ?";
        try (Connection conn = DBUtils.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, id);
            pstmt.setInt(2, userId);
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public Expense getExpenseById(int id, int userId) {
        String sql = "SELECT * FROM expenses WHERE id = ? AND user_id = ?";
        try (Connection conn = DBUtils.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, id);
            pstmt.setInt(2, userId);
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    return mapResultSetToExpense(rs);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public BigDecimal getTotalExpensesThisMonth(int userId) {
        // 使用明确的日期范围 (本月第一天到最后一天)，确保跨月逻辑准确
        String sql = "SELECT SUM(amount) FROM expenses WHERE user_id = ? " +
                     "AND expense_date >= DATE_FORMAT(CURRENT_DATE(), '%Y-%m-01') " +
                     "AND expense_date <= LAST_DAY(CURRENT_DATE())";
        try (Connection conn = DBUtils.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, userId);
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    BigDecimal total = rs.getBigDecimal(1);
                    // 增加边界校验：空数据时显示 0.00
                    return total != null ? total.setScale(2, BigDecimal.ROUND_HALF_UP) : new BigDecimal("0.00");
                }
            }
        } catch (SQLException e) {
            // 异常时在后台打印日志，外层 Servlet 会处理友好提示
            e.printStackTrace();
        }
        return new BigDecimal("0.00");
    }

    public Map<String, BigDecimal> getMonthlyStats(int userId) {
        Map<String, BigDecimal> stats = new java.util.LinkedHashMap<>();
        String sql = "SELECT DATE_FORMAT(expense_date, '%Y-%m') as month, SUM(amount) as total " +
                     "FROM expenses WHERE user_id = ? " +
                     "GROUP BY month ORDER BY month DESC";
        try (Connection conn = DBUtils.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, userId);
            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    stats.put(rs.getString("month"), rs.getBigDecimal("total").setScale(2, BigDecimal.ROUND_HALF_UP));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return stats;
    }

    private Expense mapResultSetToExpense(ResultSet rs) throws SQLException {
        Expense expense = new Expense();
        expense.setId(rs.getInt("id"));
        expense.setUserId(rs.getInt("user_id"));
        expense.setAmount(rs.getBigDecimal("amount"));
        expense.setCategory(rs.getString("category"));
        expense.setExpenseDate(rs.getDate("expense_date"));
        expense.setDescription(rs.getString("description"));
        expense.setCreatedAt(rs.getTimestamp("created_at"));
        return expense;
    }
}
