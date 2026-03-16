package com.finance.dao;

import com.finance.model.Expense;
import com.finance.model.User;
import org.junit.Assert;
import org.junit.Before;
import org.junit.Test;

import java.math.BigDecimal;
import java.sql.Date;
import java.util.Calendar;

public class ExpenseDAOTest {
    private ExpenseDAO expenseDAO;
    private int testUserId = 1; // 假设测试用户ID为1

    @Before
    public void setUp() {
        expenseDAO = new ExpenseDAO();
    }

    @Test
    public void testAddPaymentAndVerifyTotal() {
        // 1. 获取初始总金额
        BigDecimal initialTotal = expenseDAO.getTotalExpensesThisMonth(testUserId);
        
        // 2. 模拟支付 100.00
        Expense payment = new Expense();
        payment.setUserId(testUserId);
        payment.setAmount(new BigDecimal("100.00"));
        payment.setCategory("测试");
        payment.setExpenseDate(new Date(System.currentTimeMillis()));
        payment.setDescription("支付记录100测试");
        
        boolean success = expenseDAO.addExpense(payment);
        Assert.assertTrue("支付记录应保存成功", success);
        
        // 3. 验证总金额是否增加 100.00
        BigDecimal newTotal = expenseDAO.getTotalExpensesThisMonth(testUserId);
        BigDecimal expectedTotal = initialTotal.add(new BigDecimal("100.00")).setScale(2, BigDecimal.ROUND_HALF_UP);
        
        Assert.assertEquals("支付后总金额应增加100", expectedTotal, newTotal);
    }

    @Test
    public void testGetTotalExpensesThisMonth() {
        // 由于是集成测试需要数据库环境，此处仅作为结构演示。
        // 在真实环境下，建议使用 H2 内存数据库或测试专用数据库。
        
        BigDecimal total = expenseDAO.getTotalExpensesThisMonth(testUserId);
        Assert.assertNotNull(total);
        // 断言金额精度为2位
        Assert.assertEquals(2, total.scale());
    }

    @Test
    public void testDateRangeLogic() {
        // 模拟当前月份的日期
        Calendar cal = Calendar.getInstance();
        Date today = new Date(cal.getTimeInMillis());
        
        // 跨月日期模拟 (上个月)
        cal.add(Calendar.MONTH, -1);
        Date lastMonth = new Date(cal.getTimeInMillis());
        
        // 验证点：SQL 中的日期过滤逻辑应确保只统计本月
        System.out.println("Testing logic for: " + today + " vs " + lastMonth);
    }
}
