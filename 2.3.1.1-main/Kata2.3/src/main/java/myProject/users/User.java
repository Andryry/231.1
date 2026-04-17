package myProject.users;

import javax.persistence.*;
import javax.validation.constraints.Email;
import javax.validation.constraints.Min;
import javax.validation.constraints.NotBlank;
import javax.validation.constraints.Pattern;

@Entity
@Table(name = "users")
public class User {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;



    @NotBlank(message = "Name is null")
    @Pattern(regexp = "^[a-zA-Zа-яА-ЯёЁ]+$", message = "Only word")
    @Column(name = "first_name", nullable = false)
    private String firstName;

    @NotBlank(message = "Name is null")
    @Pattern(regexp = "^[a-zA-Zа-яА-ЯёЁ]+$", message = "Only word")
    @Column(name = "last_name", nullable = false)
    private String lastName;

    @NotBlank(message = "Email need not null")
    @Email(message = "email not current")
    @Column(name = "email", nullable = false, unique = true)
    private String email;

    @Min(value = 1, message = "Age is 0 ")
    @Column(name = "age")
    private Integer age;


    public User() {
    }

    public User(String firstName, String lastName, String email, Integer age) {
        this.firstName = firstName;
        this.lastName = lastName;
        this.email = email;
        this.age = age;
    }


    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getFirstName() {
        return firstName;
    }

    public void setFirstName(String firstName) {
        this.firstName = firstName;
    }

    public String getLastName() {
        return lastName;
    }

    public void setLastName(String lastName) {
        this.lastName = lastName;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public Integer getAge() {
        return age;
    }

    public void setAge(Integer age) {
        this.age = age;
    }
}