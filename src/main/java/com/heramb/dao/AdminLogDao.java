package com.heramb.dao;

import java.util.List;

import javax.transaction.Transactional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.orm.hibernate5.HibernateTemplate;
import org.springframework.stereotype.Component;

import com.heramb.model.AdminLog;

@Component
public class AdminLogDao {

    @Autowired
    private HibernateTemplate ht;

    public HibernateTemplate getHt() {
        return ht;
    }

    public void setHt(HibernateTemplate ht) {
        this.ht = ht;
    }

    @Transactional
    public Long addAdminLog(AdminLog adminLog) {
        return (Long) ht.save(adminLog);
    }

    @Transactional
    public void updateAdminLog(AdminLog adminLog) {
        ht.update(adminLog);
    }

    @Transactional
    public void deleteAdminLog(Long id) {
        AdminLog adminLog = ht.get(AdminLog.class, id);
        if (adminLog != null) {
            ht.delete(adminLog);
        }
    }

    public AdminLog getAdminLogById(Long id) {
        return ht.get(AdminLog.class, id);
    }

    public List<AdminLog> getAllAdminLogs() {
        return ht.loadAll(AdminLog.class);
    }

    @SuppressWarnings("unchecked")
    public List<AdminLog> getAdminLogsByAdminId(Long adminId) {
        String hql = "from AdminLog where adminId = :adminId";
        return (List<AdminLog>) ht.findByNamedParam(hql, "adminId", adminId);
    }

    @SuppressWarnings("unchecked")
    public List<AdminLog> getAdminLogsByTargetUserId(Long targetUserId) {
        String hql = "from AdminLog where targetUserId = :targetUserId";
        return (List<AdminLog>) ht.findByNamedParam(hql, "targetUserId", targetUserId);
    }
}
