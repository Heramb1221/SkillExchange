package com.heramb.dao;

import java.util.List;

import javax.persistence.EntityManager;
import javax.persistence.PersistenceContext;
import javax.transaction.Transactional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.orm.hibernate5.HibernateTemplate;
import org.springframework.stereotype.Component;

import com.heramb.model.Exchange;
import com.heramb.enums.ExchangeStatus;

@Component
public class ExchangeDao {

    @Autowired
    private HibernateTemplate ht;

    public HibernateTemplate getHt() {
        return ht;
    }

    public void setHt(HibernateTemplate ht) {
        this.ht = ht;
    }

    @Transactional
    public Long addExchange(Exchange exchange) {
        return (Long) ht.save(exchange);
    }

    @Transactional
    public void updateExchange(Exchange exchange) {
        ht.update(exchange);
    }

    @Transactional
    public void deleteExchange(Long id) {
        Exchange exchange = ht.get(Exchange.class, id);
        if (exchange != null) {
            ht.delete(exchange);
        }
    }

    public Exchange getExchangeById(Long id) {
        return ht.get(Exchange.class, id);
    }

    public List<Exchange> getAllExchanges() {
        return ht.loadAll(Exchange.class);
    }

    @SuppressWarnings("unchecked")
    public List<Exchange> getExchangesByStatus(ExchangeStatus status) {
        String hql = "from Exchange where status = :status";
        return (List<Exchange>) ht.findByNamedParam(hql, "status", status);
    }

    @SuppressWarnings("unchecked")
    public List<Exchange> getExchangesByUserId(Long userId) {
        String hql = "from Exchange where fromUserId = :userId or toUserId = :userId";
        return (List<Exchange>) ht.findByNamedParam(hql, "userId", userId);
    }

    @SuppressWarnings("unchecked")
    public List<Exchange> getExchangesByUserIdAndStatus(Long userId, ExchangeStatus status) {
        String hql = "from Exchange where (fromUserId = :userId or toUserId = :userId) and status = :status";
        return (List<Exchange>) ht.findByNamedParam(
            hql,
            new String[] { "userId", "status" },
            new Object[] { userId, status }
        );
    }
    
    @PersistenceContext
    private EntityManager entityManager;

    public int getExchangesCountByUserId(Long userId) {
        Long count = entityManager.createQuery(
            "SELECT COUNT(e) FROM Exchange e WHERE e.fromUserId = :userId OR e.toUserId = :userId", Long.class)
            .setParameter("userId", userId)
            .getSingleResult();

        return (count != null) ? count.intValue() : 0;
    }
    
    @SuppressWarnings("unchecked")
    public List<Exchange> getPendingExchangesForUser(Long userId) {
        String hql = "FROM Exchange WHERE receiverId = :userId AND status = 'PENDING'";
        return (List<Exchange>) ht.findByNamedParam(hql, "userId", userId);
    }

    @Transactional
    public void updateExchangeStatus(Long exchangeId, String status) {
        Exchange ex = ht.get(Exchange.class, exchangeId);
        if (ex != null) {
            ex.setStatus(ExchangeStatus.ACCEPTED);
            ht.update(ex);
        }
    }
}
