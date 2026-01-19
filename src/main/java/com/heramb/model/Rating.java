package com.heramb.model;

import javax.persistence.*;
import java.time.LocalDate;

@Entity
@Table(name = "ratings")
public class Rating {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false)
    private Long exchangeId;

    @Column(nullable = false)
    private Long ratedByUserId;

    @Column(nullable = false)
    private Long ratedUserId;

    @Column(nullable = false)
    private int rating;

    @Column(length = 1000)
    private String reviewText;

    @Column(nullable = false)
    private LocalDate date;

    public Rating() {
    }

    public Rating(Long exchangeId, Long ratedByUserId, Long ratedUserId, int rating, String reviewText, LocalDate date) {
        this.exchangeId = exchangeId;
        this.ratedByUserId = ratedByUserId;
        this.ratedUserId = ratedUserId;
        this.rating = rating;
        this.reviewText = reviewText;
        this.date = date;
    }

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public Long getExchangeId() {
        return exchangeId;
    }

    public void setExchangeId(Long exchangeId) {
        this.exchangeId = exchangeId;
    }

    public Long getRatedByUserId() {
        return ratedByUserId;
    }

    public void setRatedByUserId(Long ratedByUserId) {
        this.ratedByUserId = ratedByUserId;
    }

    public Long getRatedUserId() {
        return ratedUserId;
    }

    public void setRatedUserId(Long ratedUserId) {
        this.ratedUserId = ratedUserId;
    }

    public int getRating() {
        return rating;
    }

    public void setRating(int rating) {
        this.rating = rating;
    }

    public String getReviewText() {
        return reviewText;
    }

    public void setReviewText(String reviewText) {
        this.reviewText = reviewText;
    }

    public LocalDate getDate() {
        return date;
    }

    public void setDate(LocalDate date) {
        this.date = date;
    }
}
