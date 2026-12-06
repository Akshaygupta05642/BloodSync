package Dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.HashMap;
import java.util.Map;

import Dbutil.DBConnection;

public class AdminDao {

    public static Map<String, Integer> getTotalBloodBankCount()
            throws SQLException {

        Map<String, Integer> map = new HashMap<>();

        try (Connection conn = DBConnection.getConnection()) {

            // 1. Total Donors
            String query1 =
                    "SELECT COUNT(*) AS count FROM blood_donor";

            try (PreparedStatement ps = conn.prepareStatement(query1);
                 ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {
                    map.put("donorCount", rs.getInt("count"));
                }
            }

            // 2. Pending Blood Requests
            String query2 =
                    "SELECT COUNT(*) AS count "
                    + "FROM blood_request "
                    + "WHERE status = ?";

            try (PreparedStatement ps = conn.prepareStatement(query2)) {

                ps.setString(1, "PENDING");

                try (ResultSet rs = ps.executeQuery()) {

                    if (rs.next()) {
                        map.put("requestCount", rs.getInt("count"));
                    }
                }
            }

            // 3. Total Available Blood Units
            String query3 =
                    "SELECT COALESCE(SUM(available_units), 0) AS total "
                    + "FROM blood_stock";

            try (PreparedStatement ps = conn.prepareStatement(query3);
                 ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {
                    map.put("availableUnits", rs.getInt("total"));
                }
            }
        }

        return map;
    }
}