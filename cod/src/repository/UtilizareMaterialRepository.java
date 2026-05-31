package repository;

import config.DatabaseConfiguration;
import model.UtilizareMaterial;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class UtilizareMaterialRepository {

    @SuppressWarnings("unchecked")
    private final GenericRepository<UtilizareMaterial> genericRepo = (GenericRepository<UtilizareMaterial>) GenericRepository.getInstance();

    public void insert(UtilizareMaterial um) {
        String sql = "INSERT INTO utilizare_material (COD_TRATAMENT, COD_MATERIAL, CANTITATE_FOLOSITA) VALUES (?, ?, ?)";

        genericRepo.executeUpdate(
                sql,
                um.getCodTratament(),
                um.getCodMaterial(),
                um.getCantitate()
        );
    }

    public List<UtilizareMaterial> findAll() {
        String sql = "SELECT * FROM utilizare_material";

        return genericRepo.executeQuery(sql, rs -> {
           try {
               return new UtilizareMaterial(
                       rs.getInt("COD_MATERIAL"),
                       rs.getInt("COD_TRATAMENT"),
                       rs.getString("CANTITATE_FOLOSITA")
               );
           } catch (Exception e) {
               return null;
           }
        });
    }
}
