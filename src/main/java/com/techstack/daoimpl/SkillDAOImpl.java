package com.techstack.daoimpl;

import java.util.List;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.Transaction;
import org.hibernate.query.Query;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import com.techstack.dao.SkillDAO;
import com.techstack.model.Skill;

@Repository
public class SkillDAOImpl implements SkillDAO {

    @Autowired
    private SessionFactory sessionFactory;

    @Override
    public void save(Skill skill) {
        Transaction tx = null;
        try (Session session = sessionFactory.openSession()) {
            tx = session.beginTransaction();
            session.persist(skill);
            tx.commit();
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            throw e;
        }
    }

    @Override
    public void update(Skill skill) {
        Transaction tx = null;
        try (Session session = sessionFactory.openSession()) {
            tx = session.beginTransaction();
            session.merge(skill);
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
            Skill skill = findById(id);
            if (skill != null) {
                session.remove(skill);
            }
            tx.commit();
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            throw e;
        }
    }

    @Override
    public Skill findById(int id) {
        try (Session session = sessionFactory.openSession()) {
            return session.get(Skill.class, id);
        }
    }

    @Override
    public List<Skill> findByUserId(int userId) {
        try (Session session = sessionFactory.openSession()) {
            String hql = "FROM Skill s WHERE s.user.id = :userId";
            Query<Skill> query = session.createQuery(hql, Skill.class);
            query.setParameter("userId", userId);
            return query.list();
        }
    }
}
