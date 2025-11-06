package model;

import java.util.ArrayList;
import java.util.List;

import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.EntityTransaction;
import jakarta.persistence.Persistence;
import jakarta.persistence.criteria.CriteriaBuilder;
import jakarta.persistence.criteria.CriteriaQuery;
import jakarta.persistence.criteria.Predicate;
import jakarta.persistence.criteria.Root;


public class ShainDAO {

    private EntityManagerFactory emf = Persistence.createEntityManagerFactory("IH13A19_JV31_29_06_PU");


    public List<Shain> findAll() {
        EntityManager em = emf.createEntityManager();
        try {
            return em.createQuery("SELECT s FROM Shain s", Shain.class).getResultList();
        } finally {
            em.close();
        }
    }

    /**
     * 絞り込み検索
     */
    public List<Shain> search(String userId, String name, String gender, String sortField, boolean asc) {
        EntityManager em = emf.createEntityManager();
        try {
            CriteriaBuilder cb = em.getCriteriaBuilder();
            CriteriaQuery<Shain> cq = cb.createQuery(Shain.class);
            Root<Shain> root = cq.from(Shain.class);

            List<Predicate> predicates = new ArrayList<>();

            if (userId != null && !userId.isEmpty()) {
                try {
                    predicates.add(cb.equal(root.get("id"), Integer.valueOf(userId)));
                } catch (NumberFormatException e) {
                    
                }
            }
            if (name != null && !name.isEmpty()) {
                predicates.add(cb.like(root.get("name"), "%" + name + "%"));
            }
            if (gender != null && !gender.isEmpty()) {
                predicates.add(cb.equal(root.get("gender"), gender));
            }

            if (!predicates.isEmpty()) {
                cq.where(cb.and(predicates.toArray(new Predicate[0])));
            }

            if ("name".equals(sortField)) {
                cq.orderBy(asc ? cb.asc(root.get("name")) : cb.desc(root.get("name")));
            } else if ("gender".equals(sortField)) {
                cq.orderBy(asc ? cb.asc(root.get("gender")) : cb.desc(root.get("gender")));
            } else {
                cq.orderBy(asc ? cb.asc(root.get("id")) : cb.desc(root.get("id")));
            }

            return em.createQuery(cq).getResultList();
        } finally {
            em.close();
        }
    }

    public Shain findById(int id) {
        EntityManager em = emf.createEntityManager();
        try {
            return em.find(Shain.class, id);
        } finally {
            em.close();
        }
    }

    public void insert(Shain shain) {
        EntityManager em = emf.createEntityManager();
        EntityTransaction tx = em.getTransaction();
        try {
            tx.begin();
            em.persist(shain);
            tx.commit();
        } catch (Exception e) {
            if (tx.isActive()) tx.rollback();
            throw e;
        } finally {
            em.close();
        }
    }

    public void update(Shain shain) {
        EntityManager em = emf.createEntityManager();
        EntityTransaction tx = em.getTransaction();
        try {
            tx.begin();
            em.merge(shain);
            tx.commit();
        } catch (Exception e) {
            if (tx.isActive()) tx.rollback();
            throw e;
        } finally {
            em.close();
        }
    }

    public void delete(int id) {
        EntityManager em = emf.createEntityManager();
        EntityTransaction tx = em.getTransaction();
        try {
            tx.begin();
            Shain shain = em.find(Shain.class, id);
            if (shain != null) {
                em.remove(shain);
            }
            tx.commit();
        } catch (Exception e) {
            if (tx.isActive()) tx.rollback();
            throw e;
        } finally {
            em.close();
        }
    }
}
