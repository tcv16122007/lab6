package com.lab6.entity;

import java.io.Serializable;
import java.util.Date;

import javax.persistence.Entity;
import javax.persistence.Id;
import javax.persistence.Table;
import javax.persistence.Temporal;
import javax.persistence.TemporalType;

@Entity
@Table(name = "ReportSummary")
public class Report implements Serializable {
    @Id
    private String groupName;
    private Long likes;
    @Temporal(TemporalType.DATE)
    private Date newest;
    @Temporal(TemporalType.DATE)
    private Date oldest;
    
    public Report() {}
    
    public Report(String groupName, Long likes, Date newest, Date oldest) {
        this.groupName = groupName;
        this.likes = likes;
        this.newest = newest;
        this.oldest = oldest;
    }
    
    // Getters and Setters
    public String getGroupName() { return groupName; }
    public void setGroupName(String groupName) { this.groupName = groupName; }
    public Long getLikes() { return likes; }
    public void setLikes(Long likes) { this.likes = likes; }
    public Date getNewest() { return newest; }
    public void setNewest(Date newest) { this.newest = newest; }
    public Date getOldest() { return oldest; }
    public void setOldest(Date oldest) { this.oldest = oldest; }
}