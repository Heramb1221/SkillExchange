package com.heramb.model;

import javax.persistence.*;
import java.time.LocalDate;

import com.heramb.enums.ExchangeStatus;

@Entity
@Table(name = "exchanges")
public class Exchange {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false)
    private Long fromUserId;

    @Column(nullable = false)
    private Long toUserId;

    @Column(nullable = false)
    private Long skillOfferedId;

    @Column(nullable = false)
    private Long skillRequestedId;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private ExchangeStatus status;

    @Column(nullable = false)
    private LocalDate exchangeDate;

    @Column
    private int localCreditsUsed;

    public Exchange() {
    }

    public Exchange(Long fromUserId, Long toUserId, Long skillOfferedId, Long skillRequestedId,
                    ExchangeStatus status, LocalDate exchangeDate, int localCreditsUsed) {
        this.fromUserId = fromUserId;
        this.toUserId = toUserId;
        this.skillOfferedId = skillOfferedId;
        this.skillRequestedId = skillRequestedId;
        this.status = status;
        this.exchangeDate = exchangeDate;
        this.localCreditsUsed = localCreditsUsed;
    }

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public Long getFromUserId() {
        return fromUserId;
    }

    public void setFromUserId(Long fromUserId) {
        this.fromUserId = fromUserId;
    }

    public Long getToUserId() {
        return toUserId;
    }

    public void setToUserId(Long toUserId) {
        this.toUserId = toUserId;
    }

    public Long getSkillOfferedId() {
        return skillOfferedId;
    }

    public void setSkillOfferedId(Long skillOfferedId) {
        this.skillOfferedId = skillOfferedId;
    }

    public Long getSkillRequestedId() {
        return skillRequestedId;
    }

    public void setSkillRequestedId(Long skillRequestedId) {
        this.skillRequestedId = skillRequestedId;
    }

    public ExchangeStatus getStatus() {
        return status;
    }

    public void setStatus(ExchangeStatus status) {
        this.status = status;
    }

    public LocalDate getExchangeDate() {
        return exchangeDate;
    }

    public void setExchangeDate(LocalDate exchangeDate) {
        this.exchangeDate = exchangeDate;
    }

    public int getLocalCreditsUsed() {
        return localCreditsUsed;
    }

    public void setLocalCreditsUsed(int localCreditsUsed) {
        this.localCreditsUsed = localCreditsUsed;
    }
}
