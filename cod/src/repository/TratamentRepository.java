package repository;

import model.Tratament;
import java.sql.*;
import java.util.List;

public class TratamentRepository {

    @SuppressWarnings("unchecked")
    private final GenericRepository<Tratament> genericRepo = (GenericRepository<Tratament>) GenericRepository.getInstance();

    public void insert(Tratament t) {
        String sql = "INSERT INTO tratament (COD_TRATAMENT, COD_CONSULTATIE, STATUS, TIP_TRATAMENT, COST_TRATAMENT, DURATA_TRATAMENT) VALUES (?, ?, ?, ?, ?, ?)";

        genericRepo.executeUpdate(
                sql,
                t.getCodTratament(),
                t.getCodConsultatie(),
                t.getStatus(),
                t.getTip(),
                t.getCost(),
                t.getDurata()
        );
    }

    public List<Tratament> findAll() {
        String sql = "SELECT * FROM tratament";

        return genericRepo.executeQuery(sql, rs -> {
            try {
                return new Tratament(
                        rs.getInt("COD_TRATAMENT"),
                        rs.getInt("COD_CONSULTATIE"),
                        rs.getString("STATUS"),
                        rs.getString("TIP_TRATAMENT"),
                        rs.getDouble("COST_TRATAMENT"),
                        rs.getInt("DURATA_TRATAMENT")
                );
            } catch (Exception e) {
                return null;
            }
        });
    }
}