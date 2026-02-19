package com.techstack.daoimpl;

import java.util.List;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.Transaction;
import org.hibernate.query.Query;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import com.techstack.dao.AchievementDAO;
import com.techstack.model.Achievement;

@Repository
public class AchievementDAOImpl implements AchievementDAO {

    @Autowired
    private SessionFactory sessionFactory;

    @Override
    public void save(Achievement achievement) {
        Transaction tx = null;
        try (Session session = sessionFactory.openSession()) {
            tx = session.beginTransaction();
            session.persist(achievement);
            tx.commit();
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            throw e;
        }
    }

    @Override
    public void update(Achievement achievement) {
        Transaction tx = null;
        try (Session session = sessionFactory.openSession()) {
            tx = session.beginTransaction();
            session.merge(achievement);
            tx.commit();
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            throw e;
        }
    }

    @Override
    public void delete(int id) {
        Transaction tx = null;
        try (Session session = sessionFactory.openSession()) {
            tx = session.beginTransaction();
            Achievement ach = (Achievement) findByUserId(id);
            if (ach != null) {
                session.remove(ach);
            }
            tx.commit();
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            throw e;
        }
    }

    @Override
    public Achievement findById(int id) {
        try (Session session = sessionFactory.openSession()) {
            return session.get(Achievement.class, id);
        }
    }

    @Override
    public List<Achievement> findByUserId(int userId) {
        try (Session session = sessionFactory.openSession()) {
            String hql = "FROM Achievement a WHERE a.user.id = :userId";
            Query<Achievement> query = session.createQuery(hql, Achievement.class);
            query.setParameter("userId", userId);
            return query.list();
        }
    }
}
