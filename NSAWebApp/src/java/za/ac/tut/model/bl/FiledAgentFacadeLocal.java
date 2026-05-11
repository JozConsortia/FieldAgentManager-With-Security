package za.ac.tut.model.bl;

import java.util.List;
import javax.ejb.Local;
import za.ac.tut.model.entity.FiledAgent;

@Local
public interface FiledAgentFacadeLocal {
    void create(FiledAgent filedAgent);
    void edit(FiledAgent filedAgent);
    void remove(FiledAgent filedAgent);
    FiledAgent find(Object id);
    List<FiledAgent> findAll();
    List<FiledAgent> findRange(int[] range);
    int count();
    
    List<FiledAgent> findByGender(char gender);
    List<FiledAgent> findMarriedByGender(char gender);
    List<FiledAgent> findByAgeRangeAndGender(int minAge, int maxAge, char gender);
    FiledAgent findOldestAgent();
}