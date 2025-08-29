package be.brentsimons.flywaytest.shop;

import jakarta.annotation.PostConstruct;
import org.springframework.stereotype.Service;

@Service
public class ShopService {

    private final PersonRepository personRepository;

    ShopService(final PersonRepository personRepository) {
        this.personRepository = personRepository;
    }

    @PostConstruct
    void init() {
        Person person = new Person();
        person.setFirstName("John");
        person.setLastName("Smith");
        person.setEmail("john.smith@gmail.com");
        person.setAddress("241 City Rd, London EC1V 1JQ, United Kingdom");

        personRepository.save(person);
    }
}
