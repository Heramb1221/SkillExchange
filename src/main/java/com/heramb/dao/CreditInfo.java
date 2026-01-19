package com.heramb.dao;

import com.heramb.model.User;
import com.heramb.model.Credit;

public class CreditInfo {
    private User user;
    private Credit credit;
    private int avgPerExchange;

    // Getters & Setters
    public User getUser() { return user; }
    public void setUser(User user) { this.user = user; }

    public Credit getCredit() { return credit; }
    public void setCredit(Credit credit) { this.credit = credit; }

    public int getAvgPerExchange() { return avgPerExchange; }
    public void setAvgPerExchange(int avgPerExchange) { this.avgPerExchange = avgPerExchange; }
}
