package za.ac.tut.model.entity;

import java.util.Date;
import javax.annotation.Generated;
import javax.persistence.metamodel.SingularAttribute;
import javax.persistence.metamodel.StaticMetamodel;

@Generated(value="EclipseLink-2.6.1.v20150605-rNA", date="2026-05-11T03:45:38")
@StaticMetamodel(FiledAgent.class)
public class FiledAgent_ { 

    public static volatile SingularAttribute<FiledAgent, String> id;
    public static volatile SingularAttribute<FiledAgent, Date> creationDate;
    public static volatile SingularAttribute<FiledAgent, String> name;
    public static volatile SingularAttribute<FiledAgent, Integer> age;
    public static volatile SingularAttribute<FiledAgent, Date> dob;
    public static volatile SingularAttribute<FiledAgent, Character> gender;
    public static volatile SingularAttribute<FiledAgent, String> maritalStatus;

}