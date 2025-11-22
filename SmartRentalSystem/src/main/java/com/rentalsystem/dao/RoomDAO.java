package com.rentalsystem.dao;

import com.rentalsystem.model.Room;
import com.rentalsystem.utils.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class RoomDAO {

    // ADD ROOM
    public boolean addRoom(Room r) {

        String sql = "INSERT INTO rooms (owner_id, location, rent, type, description, furnished, available) " +
                     "VALUES (?, ?, ?, ?, ?, ?, ?)";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setLong(1, r.getOwnerId());
            ps.setString(2, r.getLocation());
            ps.setInt(3, r.getRent());
            ps.setString(4, r.getType());
            ps.setString(5, r.getDescription());
            ps.setBoolean(6, r.isFurnished());
            ps.setBoolean(7, r.isAvailable());

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    // UPDATE ROOM
    public boolean updateRoom(Room r) {

        String sql = "UPDATE rooms SET location=?, rent=?, type=?, description=?, furnished=?, available=? " +
                     "WHERE room_id=?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, r.getLocation());
            ps.setInt(2, r.getRent());
            ps.setString(3, r.getType());
            ps.setString(4, r.getDescription());
            ps.setBoolean(5, r.isFurnished());
            ps.setBoolean(6, r.isAvailable());
            ps.setLong(7, r.getRoomId());

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    // DELETE ROOM
    public boolean deleteRoom(long roomId) {

        String sql = "DELETE FROM rooms WHERE room_id=?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setLong(1, roomId);
            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    // GET ROOM BY ID
    public Room getRoomById(long roomId) {

        String sql = "SELECT * FROM rooms WHERE room_id=?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setLong(1, roomId);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                Room r = new Room();
                r.setRoomId(rs.getLong("room_id"));
                r.setOwnerId(rs.getLong("owner_id"));
                r.setLocation(rs.getString("location"));
                r.setRent(rs.getInt("rent"));
                r.setType(rs.getString("type"));
                r.setDescription(rs.getString("description"));
                r.setFurnished(rs.getBoolean("furnished"));
                r.setAvailable(rs.getBoolean("available"));
                return r;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return null;
    }

    // GET ROOMS BY OWNER
    public List<Room> getRoomsByOwner(long ownerId) {

        List<Room> list = new ArrayList<>();

        String sql = "SELECT * FROM rooms WHERE owner_id=? ORDER BY room_id DESC";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setLong(1, ownerId);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Room r = new Room();
                r.setRoomId(rs.getLong("room_id"));
                r.setOwnerId(ownerId);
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

    // GET ALL ROOMS (TENANT)
    public List<Room> getAllRooms() {

        List<Room> list = new ArrayList<>();

        String sql = "SELECT * FROM rooms WHERE available=1 ORDER BY room_id DESC";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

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

    // GET ALL ROOMS (ADMIN)
    public List<Room> getAllRoomsAdmin() {

        List<Room> list = new ArrayList<>();

        String sql = "SELECT * FROM rooms ORDER BY room_id DESC";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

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

    // GET RECOMMENDED ROOMS FOR TENANT
    public List<Room> getRecommendedRooms(long tenantId) {

        List<Room> list = new ArrayList<>();

        String sql =
            "SELECT r.* FROM rooms r " +
            "JOIN preferences p ON p.tenant_id = ? " +
            "WHERE r.available = 1 " +
            "AND r.rent <= (SELECT rent FROM preferences WHERE tenant_id = ?) " +
            "ORDER BY r.rent ASC LIMIT 6";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setLong(1, tenantId);
            ps.setLong(2, tenantId);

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

}
