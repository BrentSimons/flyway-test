package be.brentsimons.flywaytest.shop;

import jakarta.persistence.*;

import java.util.List;
import java.util.Objects;
import java.util.UUID;

@Entity
@Table(name = "orders")
public class Order {

    @Id
    private UUID id;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "person_id")
    private Person person;

    @OneToMany(fetch = FetchType.EAGER, mappedBy = "order")
    private List<OrderEntry> orderedProducts;

    public Order() {
    }

    public Order(UUID id, Person person, List<OrderEntry> orderedProducts) {
        this.id = id;
        this.person = person;
        this.orderedProducts = orderedProducts;
    }

    public UUID getId() {
        return id;
    }

    public void setId(UUID id) {
        this.id = id;
    }

    public Person getPerson() {
        return person;
    }

    public void setPerson(Person person) {
        this.person = person;
    }

    public List<OrderEntry> getOrderedProducts() {
        return orderedProducts;
    }

    public void setOrderedProducts(List<OrderEntry> orderedProducts) {
        this.orderedProducts = orderedProducts;
    }

    @PrePersist
    public void prePersist() {
        this.id = UUID.randomUUID();
    }

    @Override
    public boolean equals(Object object) {
        if (object == null || getClass() != object.getClass()) return false;
        Order order = (Order) object;
        return Objects.equals(id, order.id);
    }

    @Override
    public int hashCode() {
        return Objects.hashCode(id);
    }
}
