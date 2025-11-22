package com.rentalsystem.model;

public class Bookmark {

    private long bookmarkId;
    private long tenantId;
    private long roomId;

    public long getBookmarkId() {
        return bookmarkId;
    }
    public void setBookmarkId(long bookmarkId) {
        this.bookmarkId = bookmarkId;
    }

    public long getTenantId() {
        return tenantId;
    }
    public void setTenantId(long tenantId) {
        this.tenantId = tenantId;
    }

    public long getRoomId() {
        return roomId;
    }
    public void setRoomId(long roomId) {
        this.roomId = roomId;
    }
}
