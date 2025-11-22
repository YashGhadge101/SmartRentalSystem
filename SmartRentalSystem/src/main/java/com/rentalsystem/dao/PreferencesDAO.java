package com.rentalsystem.dao;

import com.rentalsystem.model.Preferences;
import com.rentalsystem.utils.DBConnection;

import java.sql.*;

public class PreferencesDAO {

    // SAVE OR UPDATE PREFERENCES
    public boolean savePreferences(Preferences p) {

        String sql = """
            INSERT INTO preferences 
            (tenant_id, cleanliness, wakeup_time, food_type, smoking, drinking, personality) 
            VALUES (?, ?, ?, ?, ?, ?, ?)
            ON DUPLICATE KEY UPDATE 
                cleanliness=?, wakeup_time=?, food_type=?, smoking=?, drinking=?, personality=?
            """;

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setLong(1, p.getTenantId());
            ps.setInt(2, p.getCleanliness());
            ps.setString(3, p.getWakeupTime());
            ps.setString(4, p.getFoodType());
            ps.setBoolean(5, p.isSmoking());
            ps.setBoolean(6, p.isDrinking());
            ps.setString(7, p.getPersonality());

            // update part
            ps.setInt(8, p.getCleanliness());
            ps.setString(9, p.getWakeupTime());
            ps.setString(10, p.getFoodType());
            ps.setBoolean(11, p.isSmoking());
            ps.setBoolean(12, p.isDrinking());
            ps.setString(13, p.getPersonality());

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    // GET PREFERENCES BY TENANT
    public Preferences getPreferences(long tenantId) {

        String sql = "SELECT * FROM preferences WHERE tenant_id = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setLong(1, tenantId);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                Preferences p = new Preferences();
                p.setTenantId(rs.getLong("tenant_id"));
                p.setCleanliness(rs.getInt("cleanliness"));
                p.setWakeupTime(rs.getString("wakeup_time"));
                p.setFoodType(rs.getString("food_type"));
                p.setSmoking(rs.getBoolean("smoking"));
                p.setDrinking(rs.getBoolean("drinking"));
                p.setPersonality(rs.getString("personality"));

                return p;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return null;
    }
}
