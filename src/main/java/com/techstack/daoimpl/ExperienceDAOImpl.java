package com.techstack.daoimpl;

import java.util.List;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.Transaction;
import org.hibernate.query.Query;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import com.techstack.dao.ExperienceDAO;
import com.techstack.model.Experience;

@Repository
public class ExperienceDAOImpl implements ExperienceDAO {

    @Autowired
    private SessionFactory sessionFactory;

    @Override
    public void save(Experience experience) {
        Transaction tx = null;
        try (Session session = sessionFactory.openSession()) {
            tx = session.beginTransaction();
            session.persist(experience);
            tx.commit();
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            throw e;
        }
    }

    @Override
    public void update(Experience experience) {
        Transaction tx = null;
        try (Session session = sessionFactory.openSession()) {
            tx = session.beginTransaction();
            session.merge(experience);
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
            Experience exp = findById(id);
            if (exp != null) {
                session.remove(exp);
            }
            tx.commit();
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            throw e;
        }
    }

    @Override
    public Experience findById(int id) {
        try (Session session = sessionFactory.openSession()) {
            return session.get(Experience.class, id);
        }
    }

    @Override
    public List<Experience> findByUserId(int userId) {
        try (Session session = sessionFactory.openSession()) {
            String hql = "FROM Experience e WHERE e.user.id = :userId";
            Query<Experience> query = session.createQuery(hql, Experience.class);
            query.setParameter("userId", userId);
            return query.list();
        }
    }
    
    @Override
    public void deleteByUserId(int userId) {
        Transaction tx = null;
        try (Session session = sessionFactory.openSession()) {
            tx = session.beginTransaction();
            String hql = "DELETE FROM Experience e WHERE e.user.id = :userId";
            Query<?> query = session.createQuery(hql);
            query.setParameter("userId", userId);
            query.executeUpdate();
            tx.commit();
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            throw e;
        }
    }

}
