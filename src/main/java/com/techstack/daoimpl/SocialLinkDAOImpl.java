package com.techstack.daoimpl;

import java.util.List;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.Transaction;
import org.hibernate.query.Query;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import com.techstack.dao.SocialLinkDAO;
import com.techstack.model.SocialLink;

@Repository
public class SocialLinkDAOImpl implements SocialLinkDAO {

    @Autowired
    private SessionFactory sessionFactory;

    @Override
    public void save(SocialLink socialLink) {
        Transaction tx = null;
        try (Session session = sessionFactory.openSession()) {
            tx = session.beginTransaction();
            session.persist(socialLink);
            tx.commit();
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            throw e;
        }
    }

    @Override
    public void update(SocialLink socialLink) {
        Transaction tx = null;
        try (Session session = sessionFactory.openSession()) {
            tx = session.beginTransaction();
            session.merge(socialLink);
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
            SocialLink socialLink = findById(id);
            if (socialLink != null) {
                session.remove(socialLink);
            }
            tx.commit();
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            throw e;
        }
    }

    @Override
    public SocialLink findById(int id) {
        try (Session session = sessionFactory.openSession()) {
            return session.get(SocialLink.class, id);
        }
    }

    @Override
    public List<SocialLink> findByUserId(int userId) {
        try (Session session = sessionFactory.openSession()) {
            String hql = "FROM SocialLink s WHERE s.user.id = :userId";
            Query<SocialLink> query = session.createQuery(hql, SocialLink.class);
            query.setParameter("userId", userId);
            return query.list();
        }
    }
}
