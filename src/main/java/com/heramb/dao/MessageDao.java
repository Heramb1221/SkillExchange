package com.heramb.dao;

import java.util.List;

import javax.transaction.Transactional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.orm.hibernate5.HibernateTemplate;
import org.springframework.stereotype.Component;

import com.heramb.model.Message;
import com.heramb.enums.MessageStatus;

@Component
public class MessageDao {

    @Autowired
    private HibernateTemplate ht;

    public HibernateTemplate getHt() {
        return ht;
    }

    public void setHt(HibernateTemplate ht) {
        this.ht = ht;
    }

    @Transactional
    public Long addMessage(Message message) {
        return (Long) ht.save(message);
    }

    @Transactional
    public void updateMessage(Message message) {
        ht.update(message);
    }

    @Transactional
    public void deleteMessage(Long id) {
        Message message = ht.get(Message.class, id);
        if (message != null) {
            ht.delete(message);
        }
    }

    public Message getMessageById(Long id) {
        return ht.get(Message.class, id);
    }

    public List<Message> getAllMessages() {
        return ht.loadAll(Message.class);
    }

    @SuppressWarnings("unchecked")
    public List<Message> getMessagesBySenderId(Long senderId) {
        String hql = "from Message where senderId = :senderId";
        return (List<Message>) ht.findByNamedParam(hql, "senderId", senderId);
    }

    @SuppressWarnings("unchecked")
    public List<Message> getMessagesByReceiverId(Long receiverId) {
        String hql = "from Message where receiverId = :receiverId";
        return (List<Message>) ht.findByNamedParam(hql, "receiverId", receiverId);
    }

    @SuppressWarnings("unchecked")
    public List<Message> getMessagesByStatus(MessageStatus status) {
        String hql = "from Message where status = :status";
        return (List<Message>) ht.findByNamedParam(hql, "status", status);
    }
}
