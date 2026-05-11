package za.ac.tut.model.entity;

import java.io.Serializable;
import java.util.Date;
import javax.persistence.*;

@Entity
@NamedQueries({
    @NamedQuery(name = "FiledAgent.findAll", query = "SELECT f FROM FiledAgent f"),
    @NamedQuery(name = "FiledAgent.findByGender", query = "SELECT f FROM FiledAgent f WHERE f.gender = :gender"),
    @NamedQuery(name = "FiledAgent.findMarriedByGender", query = "SELECT f FROM FiledAgent f WHERE f.maritalStatus = 'Married' AND f.gender = :gender"),
    @NamedQuery(name = "FiledAgent.findByAgeRangeAndGender", query = "SELECT f FROM FiledAgent f WHERE f.age BETWEEN :minAge AND :maxAge AND f.gender = :gender"),
    @NamedQuery(name = "FiledAgent.findOldestAgent", query = "SELECT f FROM FiledAgent f ORDER BY f.age DESC")
})
public class FiledAgent implements Serializable {

    private static final long serialVersionUID = 1L;
    
    @Id
    private String id;
    private String name;
    private Integer age;
    private char gender;
    @Temporal(TemporalType.DATE)
    private Date dob;
    private String maritalStatus;
    @Temporal(TemporalType.TIMESTAMP)
    private Date creationDate;

    // Constructors
    public FiledAgent() {}

    public FiledAgent(String id, String name, Integer age, char gender, Date dob, String maritalStatus, Date creationDate) {
        this.id = id;
        this.name = name;
        this.age = age;
        this.gender = gender;
        this.dob = dob;
        this.maritalStatus = maritalStatus;
        this.creationDate = creationDate;
    }

    // Getters and Setters
    public String getId() { return id; }
    public void setId(String id) { this.id = id; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public Integer getAge() { return age; }
    public void setAge(Integer age) { this.age = age; }

    public char getGender() { return gender; }
    public void setGender(char gender) { this.gender = gender; }

    public Date getDob() { return dob; }
    public void setDob(Date dob) { this.dob = dob; }

    public String getMaritalStatus() { return maritalStatus; }
    public void setMaritalStatus(String maritalStatus) { this.maritalStatus = maritalStatus; }

    public Date getCreationDate() { return creationDate; }
    public void setCreationDate(Date creationDate) { this.creationDate = creationDate; }

    @Override
    public int hashCode() {
        return id != null ? id.hashCode() : 0;
    }

    @Override
    public boolean equals(Object obj) {
        if (!(obj instanceof FiledAgent)) return false;
        FiledAgent other = (FiledAgent) obj;
        return (this.id != null && this.id.equals(other.id));
    }

    @Override
    public String toString() {
        return "FiledAgent[id=" + id + ", name=" + name + "]";
    }
}