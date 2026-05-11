package za.ac.tut.model.bl;

import java.util.List;
import javax.ejb.Stateless;
import javax.persistence.EntityManager;
import javax.persistence.PersistenceContext;
import za.ac.tut.model.entity.FiledAgent;

@Stateless
public class FiledAgentFacade extends AbstractFacade<FiledAgent> implements FiledAgentFacadeLocal {

    @PersistenceContext(unitName = "NSAWebAppPU")
    private EntityManager em;

    @Override
    protected EntityManager getEntityManager() { return em; }

    public FiledAgentFacade() { super(FiledAgent.class); }

    @Override
    public List<FiledAgent> findByGender(char gender) {
        return em.createNamedQuery("FiledAgent.findByGender", FiledAgent.class)
                .setParameter("gender", gender)
                .getResultList();
    }

    @Override
    public List<FiledAgent> findMarriedByGender(char gender) {
        return em.createNamedQuery("FiledAgent.findMarriedByGender", FiledAgent.class)
                .setParameter("gender", gender)
                .getResultList();
    }

    @Override
    public List<FiledAgent> findByAgeRangeAndGender(int minAge, int maxAge, char gender) {
        return em.createNamedQuery("FiledAgent.findByAgeRangeAndGender", FiledAgent.class)
                .setParameter("minAge", minAge)
                .setParameter("maxAge", maxAge)
                .setParameter("gender", gender)
                .getResultList();
    }

    @Override
    public FiledAgent findOldestAgent() {
        try {
            return em.createNamedQuery("FiledAgent.findOldestAgent", FiledAgent.class)
                    .setMaxResults(1)
                    .getSingleResult();
        } catch (Exception e) {
            return null;
        }
    }
}