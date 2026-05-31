package repository;

import model.Radiografie;

import java.sql.*;
import java.util.List;

public class RadiografieRepository {
    @SuppressWarnings("unchecked")
    private final GenericRepository<Radiografie> genericRepo = (GenericRepository<Radiografie>) GenericRepository.getInstance();

    public void insert(Radiografie r) {
        String sql = "INSERT INTO radiografie (COD_RADIOGRAFIE, DATA_RADIOGRAFIE, COD_CONSULTATIE) VALUES (?, ?, ?)";

        java.sql.Date dataSql = null;
        try {
            if (r.getDataEfectuarii() != null) {
                dataSql = java.sql.Date.valueOf(r.getDataEfectuarii().trim());
            }
        } catch (IllegalArgumentException e) {
            System.err.println("Eroare format dată radiografie!");
        }

        genericRepo.executeUpdate(
                sql,
                r.getCodRadiografie(),
                dataSql,
                r.getCodConsultatie()
        );
    }

    public List<Radiografie> findAll() {
        String sql = "SELECT * FROM radiografie";

        return genericRepo.executeQuery(sql, rs -> {
            try {
                return new Radiografie(
                        rs.getInt("COD_RADIOGRAFIE"),
                        rs.getString("DATA_RADIOGRAFIE"),
                        rs.getInt("COD_CONSULTATIE")
                );
            } catch (Exception e) {
                return null;
            }
        });
    }
}
