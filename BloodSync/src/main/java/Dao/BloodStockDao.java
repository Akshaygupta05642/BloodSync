package Dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import Dbutil.DBConnection;
import Pojo.BloodStockPojo;

public class BloodStockDao {

    public static List<BloodStockPojo> getBloodStock() throws SQLException {

        String query = "SELECT blood_type, available_units, donated_units, total_units "
                     + "FROM blood_stock";

        List<BloodStockPojo> list = new ArrayList<>();

        try (Connection conn = DBConnection.getConnection();
             Statement st = conn.createStatement();
             ResultSet rs = st.executeQuery(query)) {

            while (rs.next()) {

                BloodStockPojo pojo = new BloodStockPojo();

                pojo.setBloodType(rs.getString("blood_type"));
                pojo.setAvailableUnits(rs.getInt("available_units"));
                pojo.setDonatedUnits(rs.getInt("donated_units"));
                pojo.setTotalUnits(rs.getInt("total_units"));

                list.add(pojo);
            }
        }

        return list;
    }

    public static int getAvailableUnits(Connection conn, String bloodType)
            throws SQLException {

        String query = "SELECT available_units FROM blood_stock "
                     + "WHERE blood_type = ?";

        try (PreparedStatement ps = conn.prepareStatement(query)) {

            ps.setString(1, bloodType);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {
                    return rs.getInt("available_units");
                }
            }
        }

        return 0;
    }

    public static boolean updateBloodStock(
            Connection conn,
            String bloodType,
            int requestedUnits) throws SQLException {

        String query = "UPDATE blood_stock "
                     + "SET available_units = available_units - ? "
                     + "WHERE blood_type = ? "
                     + "AND available_units >= ?";

        try (PreparedStatement ps = conn.prepareStatement(query)) {

            ps.setInt(1, requestedUnits);
            ps.setString(2, bloodType);
            ps.setInt(3, requestedUnits);

            return ps.executeUpdate() > 0;
        }
    }
}