package com.techstack.daoimpl;

import java.util.List;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.Transaction;
import org.hibernate.query.Query;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import com.techstack.dao.EducationDAO;
import com.techstack.model.Education;

@Repository
public class EducationDAOImpl implements EducationDAO {

    @Autowired
    private SessionFactory sessionFactory;

    @Override
    public void save(Education education) {
        Session session = sessionFactory.openSession();
        Transaction tx = null;
        try {
            tx = session.beginTransaction();
            session.persist(education);
            tx.commit();
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            throw e;
        } finally {
            session.close();
        }
    }

    @Override
    public void update(Education education) {
        Session session = sessionFactory.openSession();
        Transaction tx = null;
        try {
            tx = session.beginTransaction();
            session.merge(education);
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
        Transaction tx = session.beginTransaction();;
        try {
        	System.out.println("Inside delete method in edImpl");
            Education education = findById(id);
            if (education != null) {
            	System.out.println("Inside if of delete method in edImpl");
                session.remove(education);
            }
            
            System.out.println(tx);
            tx.commit();
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            throw e;
        } finally {
            session.close();
        }
    }

    @Override
    public Education findById(int id) {
        Session session = sessionFactory.openSession();
        try {
            return session.get(Education.class, id);
        } finally {
            session.close();
        }
    }

    @Override
    public List<Education> findByUserId(int userId) {
        Session session = sessionFactory.openSession();
        try {
            String hql = "FROM Education WHERE user.id = :userId";
            Query<Education> query = session.createQuery(hql, Education.class);
            query.setParameter("userId", userId);
            return query.list();
        } finally {
            session.close();
        }
    }
}
