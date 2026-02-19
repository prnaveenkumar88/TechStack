package com.techstack.daoimpl;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.Transaction;
import org.hibernate.query.Query;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import com.techstack.dao.AboutMeDAO;
import com.techstack.model.AboutMe;

@Repository
public class AboutMeDAOImpl implements AboutMeDAO {

    @Autowired
    private SessionFactory sessionFactory;

    @Override
    public void save(AboutMe aboutMe) {
        Session session = sessionFactory.openSession();
        Transaction tx = null;
        try {
            tx = session.beginTransaction();
            session.persist(aboutMe);
            tx.commit();
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            throw e;
        } finally {
            session.close();
        }
    }

    @Override
    public void update(AboutMe aboutMe) {
        Session session = sessionFactory.openSession();
        Transaction tx = null;
        try {
            tx = session.beginTransaction();
            session.merge(aboutMe);
            tx.commit();
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            throw e;
        } finally {
            session.close();
        }
    }

    @Override
    public void delete(int id) {
        Session session = sessionFactory.openSession();
        Transaction tx = null;
        try {
            tx = session.beginTransaction();
            AboutMe aboutMe = findByUserId(id);
            if (aboutMe != null) {
                session.remove(aboutMe);
            }
            tx.commit();
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            throw e;
        } finally {
            session.close();
        }
    }

    @Override
    public AboutMe findById(int id) {
        Session session = sessionFactory.openSession();
        try {
            return session.get(AboutMe.class, id);
        } finally {
            session.close();
        }
    }

    @Override
    public AboutMe findByUserId(int userId) {
        Session session = sessionFactory.openSession();
        try {
            String hql = "FROM AboutMe WHERE user.id = :userId";
            Query<AboutMe> query = session.createQuery(hql, AboutMe.class);
            query.setParameter("userId", userId);
            return query.uniqueResult();
        } finally {
            session.close();
        }
    }
}
