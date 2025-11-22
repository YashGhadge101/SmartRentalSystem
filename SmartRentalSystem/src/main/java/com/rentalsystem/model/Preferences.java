package com.rentalsystem.model;

public class Preferences {

    private long tenantId;
    private int cleanliness;
    private String wakeupTime;
    private String foodType;
    private boolean smoking;
    private boolean drinking;
    private String personality;

    public long getTenantId() {
        return tenantId;
    }
    public void setTenantId(long tenantId) {
        this.tenantId = tenantId;
    }

    public int getCleanliness() {
        return cleanliness;
    }
    public void setCleanliness(int cleanliness) {
        this.cleanliness = cleanliness;
    }

    public String getWakeupTime() {
        return wakeupTime;
    }
    public void setWakeupTime(String wakeupTime) {
        this.wakeupTime = wakeupTime;
    }

    public String getFoodType() {
        return foodType;
    }
    public void setFoodType(String foodType) {
        this.foodType = foodType;
    }

    public boolean isSmoking() {
        return smoking;
    }
    public void setSmoking(boolean smoking) {
        this.smoking = smoking;
    }

    public boolean isDrinking() {
        return drinking;
    }
    public void setDrinking(boolean drinking) {
        this.drinking = drinking;
    }

    public String getPersonality() {
        return personality;
    }
    public void setPersonality(String personality) {
        this.personality = personality;
    }
}
