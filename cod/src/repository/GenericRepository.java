package repository;

import config.DatabaseConfiguration;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import java.util.function.Function;

public class GenericRepository<T> {
    private static GenericRepository<?> instance;

    private GenericRepository() {}

    public static synchronized GenericRepository<?> getInstance() {
        if (instance == null) {
            instance = new GenericRepository<>();
        }
        return instance;
    }

    public void executeUpdate(String sql, Object... params) {
        try(Connection conn = DatabaseConfiguration.getConnection();
            PreparedStatement pstmt = conn.prepareStatement(sql)) {

            conn.setAutoCommit(false);

            for (int i = 0; i < params.length; i++) {
                pstmt.setObject(i + 1, params[i]);
            }
            pstmt.executeUpdate();
            conn.commit();
        } catch (SQLException e) {
            System.err.println("Eroare la executia operatiei generice: " + e.getMessage());
        }
    }

    public List<T> executeQuery(String sql, Function<ResultSet, T> mapper, Object... params) {
        List<T> resultList = new ArrayList<>();
        try (Connection conn = DatabaseConfiguration.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            for (int i = 0; i < params.length; i++) {
                pstmt.setObject(i + 1, params[i]);
            }

            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    resultList.add(mapper.apply(rs));
                }
            }
        } catch (SQLException e) {
            System.err.println("Eroare la executia operatiei generice: " + e.getMessage());
        }
        return resultList;
    }
}
