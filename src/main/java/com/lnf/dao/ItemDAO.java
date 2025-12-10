package com.lnf.dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import com.lnf.model.Item;

public class ItemDAO {

    private String jdbcURL = "jdbc:mysql://localhost:3306/lostfounddb";
    private String jdbcUsername = "root";
    private String jdbcPassword = "743426";

    private static final String INSERT_SQL =
            "INSERT INTO items(itemName, description, status, contact) VALUES (?,?,?,?)";

    private static final String SELECT_ALL =
            "SELECT * FROM items";

    private static final String SELECT_BY_ID =
            "SELECT * FROM items WHERE id=?";

    private static final String UPDATE_SQL =
            "UPDATE items SET itemName=?, description=?, status=?, contact=? WHERE id=?";

    private static final String DELETE_SQL =
            "DELETE FROM items WHERE id=?";

    protected Connection getConnection() {
        Connection con = null;
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection(jdbcURL, jdbcUsername, jdbcPassword);
        } catch (Exception e) {
            e.printStackTrace();
        }
        return con;
    }

    public void insertItem(Item item) {
        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(INSERT_SQL)) {

            ps.setString(1, item.getItemName());
            ps.setString(2, item.getDescription());
            ps.setString(3, item.getStatus());
            ps.setString(4, item.getContact());
            ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public List<Item> getAllItems() {
        List<Item> list = new ArrayList<>();
        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(SELECT_ALL)) {

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                list.add(new Item(
                        rs.getInt("id"),
                        rs.getString("itemName"),
                        rs.getString("description"),
                        rs.getString("status"),
                        rs.getString("contact")
                ));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    public Item getItem(int id) {
        Item item = null;
        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(SELECT_BY_ID)) {

            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                item = new Item(
                        rs.getInt("id"),
                        rs.getString("itemName"),
                        rs.getString("description"),
                        rs.getString("status"),
                        rs.getString("contact")
                );
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return item;
    }

    public void updateItem(Item item) {
        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(UPDATE_SQL)) {

            ps.setString(1, item.getItemName());
            ps.setString(2, item.getDescription());
            ps.setString(3, item.getStatus());
            ps.setString(4, item.getContact());
            ps.setInt(5, item.getId());
            ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public void deleteItem(int id) {
        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(DELETE_SQL)) {

            ps.setInt(1, id);
            ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
