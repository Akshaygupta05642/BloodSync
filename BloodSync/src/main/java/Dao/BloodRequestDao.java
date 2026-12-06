package Dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import Dbutil.DBConnection;
import Pojo.BloodRequestPojo;

public class BloodRequestDao {

    public static boolean addBloodRequest(BloodRequestPojo pojo) throws SQLException {

        String query = "INSERT INTO blood_request "
                + "(hospital_name, blood_type, urgency, requested_units) "
                + "VALUES (?, ?, ?, ?)";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {

            ps.setString(1, pojo.getHospitalName());
            ps.setString(2, pojo.getBloodType());
            ps.setString(3, pojo.getUrgency());
            ps.setInt(4, pojo.getRequestedUnits());

            return ps.executeUpdate() > 0;
        }
    }

    public static List<BloodRequestPojo> getAllBloodRequest() throws SQLException {

        String query = "SELECT request_id, hospital_name, blood_type, "
                + "urgency, request_date, status, requested_units "
                + "FROM blood_request "
                + "ORDER BY request_date DESC";

        try (Connection conn = DBConnection.getConnection();
             Statement st = conn.createStatement();
             ResultSet rs = st.executeQuery(query)) {

            List<BloodRequestPojo> list = new ArrayList<>();

            while (rs.next()) {

                BloodRequestPojo pojo = new BloodRequestPojo();

                pojo.setRequestId(rs.getInt("request_id"));
                pojo.setHospitalName(rs.getString("hospital_name"));
                pojo.setBloodType(rs.getString("blood_type"));
                pojo.setUrgency(rs.getString("urgency"));
                pojo.setRequestDate(rs.getDate("request_date"));
                pojo.setStatus(rs.getString("status"));
                pojo.setRequestedUnits(rs.getInt("requested_units"));

                list.add(pojo);
            }

            return list;
        }
    }

    public static String updateStatusById(int id, String status)
            throws SQLException {

        // REJECT
        if ("Rejected".equalsIgnoreCase(status)) {

            try (Connection conn = DBConnection.getConnection()) {

                boolean updated = updateStatus(conn, "REJECTED", id);

                return updated ? "Success" : "Failed";
            }
        }

        // APPROVE
        if (!"Approved".equalsIgnoreCase(status)) {
            return "Invalid Status";
        }

        String query =
                "SELECT blood_type, requested_units, status "
                + "FROM blood_request "
                + "WHERE request_id = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {

            conn.setAutoCommit(false);

            try {

                ps.setInt(1, id);

                String bloodType;
                int requestedUnits;
                String currentStatus;

                try (ResultSet rs = ps.executeQuery()) {

                    if (!rs.next()) {
                        conn.rollback();
                        return "Request Not Found";
                    }

                    bloodType = rs.getString("blood_type");
                    requestedUnits = rs.getInt("requested_units");
                    currentStatus = rs.getString("status");
                }

                // Already processed request
                if (!"PENDING".equalsIgnoreCase(currentStatus)) {
                    conn.rollback();
                    return "Request Already Processed";
                }

                // Check available blood
                int availableUnits =
                        BloodStockDao.getAvailableUnits(conn, bloodType);

                if (availableUnits < requestedUnits) {
                    conn.rollback();
                    return "Units is Not Available";
                }

                // Deduct blood stock
                boolean stockUpdated =
                        BloodStockDao.updateBloodStock(
                                conn,
                                bloodType,
                                requestedUnits
                        );

                if (!stockUpdated) {
                    conn.rollback();
                    return "Blood Stock Update Failed";
                }

                // Approve request
                boolean statusUpdated =
                        updateStatus(conn, "APPROVED", id);

                if (!statusUpdated) {
                    conn.rollback();
                    return "Request Status Update Failed";
                }

                // Everything successful
                conn.commit();

                return "Success";

            } catch (SQLException e) {

                conn.rollback();
                throw e;

            } finally {

                conn.setAutoCommit(true);
            }
        }
    }

    private static boolean updateStatus(
            Connection conn,
            String status,
            int id) throws SQLException {

        String query =
                "UPDATE blood_request "
                + "SET status = ? "
                + "WHERE request_id = ?";

        try (PreparedStatement ps = conn.prepareStatement(query)) {

            ps.setString(1, status);
            ps.setInt(2, id);

            return ps.executeUpdate() > 0;
        }
    }
}