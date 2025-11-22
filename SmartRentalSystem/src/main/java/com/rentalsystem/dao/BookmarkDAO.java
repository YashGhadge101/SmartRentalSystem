package com.rentalsystem.dao;

import com.rentalsystem.model.Bookmark;
import com.rentalsystem.model.Room;
import com.rentalsystem.utils.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class BookmarkDAO {

    // ADD BOOKMARK
    public boolean addBookmark(long tenantId, long roomId) {

        String sql = "INSERT IGNORE INTO bookmarks (tenant_id, room_id) VALUES (?, ?)";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setLong(1, tenantId);
            ps.setLong(2, roomId);

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    // GET ALL BOOKMARKS FOR TENANT
    public List<Room> getBookmarkedRooms(long tenantId) {

        List<Room> list = new ArrayList<>();

        String sql = """
                SELECT r.*
                FROM bookmarks b
                JOIN rooms r ON b.room_id = r.room_id
                WHERE b.tenant_id = ?
                """;

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setLong(1, tenantId);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Room r = new Room();
                r.setRoomId(rs.getLong("room_id"));
                r.setOwnerId(rs.getLong("owner_id"));
                r.setLocation(rs.getString("location"));
                r.setRent(rs.getInt("rent"));
                r.setType(rs.getString("type"));
                r.setDescription(rs.getString("description"));
                r.setFurnished(rs.getBoolean("furnished"));
                r.setAvailable(rs.getBoolean("available"));

                list.add(r);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    // DELETE BOOKMARK
    public boolean removeBookmark(long tenantId, long roomId) {

        String sql = "DELETE FROM bookmarks WHERE tenant_id = ? AND room_id = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setLong(1, tenantId);
            ps.setLong(2, roomId);

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }
}
