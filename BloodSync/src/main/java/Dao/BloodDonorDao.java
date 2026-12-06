package Dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import Dbutil.DBConnection;
import Pojo.BloodDonorPojo;

public class BloodDonorDao {

//   public static boolean addDonor(BloodDonorPojo pojo) throws SQLException {
//
//        String query = "INSERT INTO blood_donor "
//                     + "(name, blood_type, city, contact, blood_unit) "
//                     + "VALUES (?, ?, ?, ?, ?)";
//
//        try (Connection conn = DBConnection.getConnection();
//             PreparedStatement ps = conn.prepareStatement(query)) {
//
//            ps.setString(1, pojo.getName());
//            ps.setString(2, pojo.getBloodType());
//            ps.setString(3, pojo.getCity());
//            ps.setString(4, pojo.getContact());
//            ps.setInt(5, pojo.getBloodUnits());
//
//            return ps.executeUpdate() > 0;
//        }
//    }
	
	public static boolean addDonor(BloodDonorPojo pojo) throws SQLException {

	    String query = "INSERT INTO blood_donor "
	                 + "(name, blood_type, city, contact, blood_unit) "
	                 + "VALUES (?, ?, ?, ?, ?)";

	    try (Connection conn = DBConnection.getConnection();
	         PreparedStatement ps = conn.prepareStatement(query)) {

	        System.out.println("========== ADD DONOR ==========");
	        System.out.println("Name: " + pojo.getName());
	        System.out.println("Blood Type: " + pojo.getBloodType());
	        System.out.println("City: " + pojo.getCity());
	        System.out.println("Contact: " + pojo.getContact());
	        System.out.println("Blood Units: " + pojo.getBloodUnits());

	        ps.setString(1, pojo.getName());
	        ps.setString(2, pojo.getBloodType());
	        ps.setString(3, pojo.getCity());
	        ps.setString(4, pojo.getContact());
	        ps.setInt(5, pojo.getBloodUnits());

	        int result = ps.executeUpdate();

	        System.out.println("Rows inserted: " + result);
	        System.out.println("===============================");

	        return result > 0;
	    }
	}

    public static List<BloodDonorPojo> getBloodDonors() throws SQLException {

        String query = "SELECT doonar_id, name, blood_type, city, contact, blood_unit "
                     + "FROM blood_donor";

        try (Connection conn = DBConnection.getConnection();
             Statement st = conn.createStatement();
             ResultSet rs = st.executeQuery(query)) {

            List<BloodDonorPojo> list = new ArrayList<>();

            while (rs.next()) {

                BloodDonorPojo pojo = new BloodDonorPojo();

                pojo.setDonorId(rs.getInt("doonar_id"));
                pojo.setName(rs.getString("name"));
                pojo.setBloodType(rs.getString("blood_type"));
                pojo.setCity(rs.getString("city"));
                pojo.setContact(rs.getString("contact"));
                pojo.setBloodUnits(rs.getInt("blood_unit"));

                list.add(pojo);
            }

            return list;
        }
    }

    public static boolean deleteDonorById(int donorId) throws SQLException {

        String query = "DELETE FROM blood_donor WHERE doonar_id = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {

            ps.setInt(1, donorId);

            return ps.executeUpdate() > 0;
        }
    }

    public static boolean updateDonorUnitById(
            int donorId,
            int bloodUnits) throws SQLException {

        String getBloodTypeQuery =
                "SELECT blood_type FROM blood_donor WHERE doonar_id = ?";

        String updateDonorQuery =
                "UPDATE blood_donor SET blood_unit = ? "
              + "WHERE doonar_id = ?";

        try (Connection conn = DBConnection.getConnection()) {

            conn.setAutoCommit(false);

            String bloodType = null;

            // 1. Get donor blood type
            try (PreparedStatement ps =
                    conn.prepareStatement(getBloodTypeQuery)) {

                ps.setInt(1, donorId);

                try (ResultSet rs = ps.executeQuery()) {

                    if (rs.next()) {
                        bloodType = rs.getString("blood_type");
                    } else {
                        conn.rollback();
                        return false;
                    }
                }
            }

            // 2. Update donor blood unit
            try (PreparedStatement ps =
                    conn.prepareStatement(updateDonorQuery)) {

                ps.setInt(1, bloodUnits);
                ps.setInt(2, donorId);

                if (ps.executeUpdate() <= 0) {
                    conn.rollback();
                    return false;
                }
            }

            // 3. Update blood stock
            boolean result = BloodStockDao.updateBloodStock(
                    conn,
                    bloodType,
                    bloodUnits
            );

            if (result) {
                conn.commit();
                return true;
            }

            conn.rollback();
            return false;
        }
    }
}