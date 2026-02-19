package com.techstack.daoimpl;

import java.util.List;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.Transaction;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import com.techstack.dao.LanguageKnownDAO;
import com.techstack.model.LanguageKnown;

@Repository
public class LanguageKnownDAOImpl implements LanguageKnownDAO {

    @Autowired
    private SessionFactory sessionFactory;

    @Override
    public void addLanguage(LanguageKnown language) {
        Session session = sessionFactory.openSession();
        Transaction tx = null;
        try {
            tx = session.beginTransaction();
            session.persist(language);
            tx.commit();
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            e.printStackTrace();
        } finally {
            session.close();
        }
    }

    @Override
    public List<LanguageKnown> getLanguagesByUserId(int userId) {
        try (Session session = sessionFactory.openSession()) {
            return session.createQuery(
                "FROM LanguageKnown l WHERE l.user.id = :userId",
                LanguageKnown.class
            )
            .setParameter("userId", userId)
            .list();
        }
    }

    

    @Override
    public void deleteLanguage(int languageId) {
        Session session = sessionFactory.openSession();
        Transaction tx = null;
        try {
            tx = session.beginTransaction();
            LanguageKnown lang = session.get(LanguageKnown.class, languageId);
            if (lang != null) {
                session.remove(lang);
            }
            tx.commit();
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            e.printStackTrace();
        } finally {
            session.close();
        }
    }

    @Override
    public void updateLanguage(LanguageKnown language) {
        Session session = sessionFactory.openSession();
        Transaction tx = null;
        try {
            tx = session.beginTransaction();
            session.merge(language);
            tx.commit();
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            e.printStackTrace();
        } finally {
            session.close();
        }
    }
}
