package com.rentalsystem.utils;
public class DBTest {
    public static void main(String[] args) {
        if (DBConnection.getConnection() == null) {
            System.out.println("Connection is NULL — check URL/user/pass/driver");
        } else {
            System.out.println("Connection OK");
        }
    }
}
