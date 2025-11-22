package com.rentalsystem.dao;

import com.rentalsystem.model.Application;
import com.rentalsystem.utils.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ApplicationDAO {

    // APPLY FOR ROOM
    public long applyForRoom(long tenantId, long roomId) {

        String sql = "INSERT INTO applications (tenant_id, room_id, date, status) VALUES (?, ?, CURDATE(), 'pending')";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {

            ps.setLong(1, tenantId);
            ps.setLong(2, roomId);

            int rows = ps.executeUpdate();

            if (rows > 0) {
                ResultSet rs = ps.getGeneratedKeys();
                if (rs.next()) return rs.getLong(1);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return -1;
    }

    // Fetch all applications for an owner (for dashboard)
    public List<Application> getApplicationsByOwner(long ownerId) {

        List<Application> list = new ArrayList<>();

        String sql = """
                SELECT a.app_id, a.tenant_id, a.room_id, a.date, a.status
                FROM applications a
                JOIN rooms r ON a.room_id = r.room_id
                WHERE r.owner_id = ?
                ORDER BY a.app_id DESC
                """;

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setLong(1, ownerId);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Application app = new Application();
                app.setAppId(rs.getLong("app_id"));
                app.setTenantId(rs.getLong("tenant_id"));
                app.setRoomId(rs.getLong("room_id"));
                app.setDate(rs.getString("date"));
                app.setStatus(rs.getString("status"));

                list.add(app);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }
}
