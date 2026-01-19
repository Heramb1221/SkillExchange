package com.heramb.dao;

import java.util.List;

import javax.transaction.Transactional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.orm.hibernate5.HibernateTemplate;
import org.springframework.stereotype.Component;

import com.heramb.model.Skill;

@Component
public class SkillDao {

    @Autowired
    private HibernateTemplate ht;

    public HibernateTemplate getHt() {
        return ht;
    }

    public void setHt(HibernateTemplate ht) {
        this.ht = ht;
    }

    @Transactional
    public Long addSkill(Skill skill) {
        return (Long) ht.save(skill);
    }

    @Transactional
    public void updateSkill(Skill skill) {
        ht.update(skill);
    }

    @Transactional
    public void deleteSkill(Long id) {
        Skill skill = ht.get(Skill.class, id);
        if (skill != null) {
            ht.delete(skill);
        }
    }

    public Skill getSkillById(Long id) {
        return ht.get(Skill.class, id);
    }

    public List<Skill> getAllSkills() {
        return ht.loadAll(Skill.class);
    }

    @SuppressWarnings("unchecked")
    public List<Skill> getSkillsByUserId(Long userId) {
        String hql = "from Skill where userId = :userId";
        return (List<Skill>) ht.findByNamedParam(hql, "userId", userId);
    }

    @SuppressWarnings("unchecked")
    public List<Skill> getSkillsByCategory(String category) {
        String hql = "from Skill where category = :category";
        return (List<Skill>) ht.findByNamedParam(hql, "category", category);
    }

    @SuppressWarnings("unchecked")
    public List<Skill> getSkillsByAvailability(Boolean availability) {
        String hql = "from Skill where availability = :availability";
        return (List<Skill>) ht.findByNamedParam(hql, "availability", availability);
    }

    @SuppressWarnings("unchecked")
    public List<Skill> getSkillsByUserIdAndAvailability(Long userId, Boolean availability) {
        String hql = "from Skill where userId = :userId and availability = :availability";
        return (List<Skill>) ht.findByNamedParam(
            hql,
            new String[] { "userId", "availability" },
            new Object[] { userId, availability }
        );
    }
    
    @SuppressWarnings("unchecked")
    public List<Skill> getSkillsNotByUser(Long userId) {
        String hql = "FROM Skill WHERE userId != :userId AND availability = true";
        return (List<Skill>) ht.findByNamedParam(hql, "userId", userId);
    }

}
