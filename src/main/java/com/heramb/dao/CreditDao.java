package com.heramb.dao;

import java.util.List;

import javax.transaction.Transactional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.orm.hibernate5.HibernateTemplate;
import org.springframework.stereotype.Component;

import com.heramb.model.Credit;

@Component
public class CreditDao {

    @Autowired
    private HibernateTemplate ht;

    public HibernateTemplate getHt() {
        return ht;
    }

    public void setHt(HibernateTemplate ht) {
        this.ht = ht;
    }

    @Transactional
    public Long addCredit(Credit credit) {
        return (Long) ht.save(credit);
    }

    @Transactional
    public void updateCredit(Credit credit) {
        ht.update(credit);
    }

    @Transactional
    public void deleteCredit(Long id) {
        Credit credit = ht.get(Credit.class, id);
        if (credit != null) {
            ht.delete(credit);
        }
    }

    public Credit getCreditById(Long id) {
        return ht.get(Credit.class, id);
    }

    public List<Credit> getAllCredits() {
        return ht.loadAll(Credit.class);
    }

    @SuppressWarnings("unchecked")
    public Credit getCreditByUserId(Long userId) {
        String hql = "from Credit where userId = :userId";
        List<Credit> credits = (List<Credit>) ht.findByNamedParam(hql, "userId", userId);
        return (credits.isEmpty()) ? null : credits.get(0);
    }
}
