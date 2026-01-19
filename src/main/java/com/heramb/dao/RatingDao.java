package com.heramb.dao;

import java.util.List;

import javax.persistence.EntityManager;
import javax.persistence.PersistenceContext;
import javax.transaction.Transactional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.orm.hibernate5.HibernateTemplate;
import org.springframework.stereotype.Component;

import com.heramb.model.Rating;

@Component
public class RatingDao {

    @Autowired
    private HibernateTemplate ht;

    public HibernateTemplate getHt() {
        return ht;
    }

    public void setHt(HibernateTemplate ht) {
        this.ht = ht;
    }

    @Transactional
    public Long addRating(Rating rating) {
        return (Long) ht.save(rating);
    }

    @Transactional
    public void updateRating(Rating rating) {
        ht.update(rating);
    }

    @Transactional
    public void deleteRating(Long id) {
        Rating rating = ht.get(Rating.class, id);
        if (rating != null) {
            ht.delete(rating);
        }
    }

    public Rating getRatingById(Long id) {
        return ht.get(Rating.class, id);
    }

    public List<Rating> getAllRatings() {
        return ht.loadAll(Rating.class);
    }

    @SuppressWarnings("unchecked")
    public List<Rating> getRatingsByRatedUserId(Long ratedUserId) {
        String hql = "from Rating where ratedUserId = :ratedUserId";
        return (List<Rating>) ht.findByNamedParam(hql, "ratedUserId", ratedUserId);
    }

    @SuppressWarnings("unchecked")
    public List<Rating> getRatingsByExchangeId(Long exchangeId) {
        String hql = "from Rating where exchangeId = :exchangeId";
        return (List<Rating>) ht.findByNamedParam(hql, "exchangeId", exchangeId);
    }
    
    @PersistenceContext
    private EntityManager entityManager;

    public Double getAverageRatingByUserId(Long userId) {
        String hql = "SELECT AVG(r.rating) FROM Rating r WHERE r.ratedUserId = :userId";
        return (Double) entityManager.createQuery(hql)
                .setParameter("userId", userId)
                .getSingleResult();
    }
}
