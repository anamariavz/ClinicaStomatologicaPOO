package repository;

import model.Proteze;
import java.sql.*;
import java.util.List;

public class ProtezaRepository {
    @SuppressWarnings("unchecked")
    private final GenericRepository<Proteze> genericRepo = (GenericRepository<Proteze>) GenericRepository.getInstance();

    public void insert(Proteze p) {
        String sql = "INSERT INTO proteze (TIP_PROTEZA, CNP_TEHNICIAN, COD_CONSULTATIE) VALUES (?, ?, ?)";

        genericRepo.executeUpdate(
                sql,
                p.getTipProteza(),
                p.getCnpTehnician(),
                p.getCodConsultatie()
        );
    }

    public List<Proteze> findAll() {
        String sql = "SELECT * FROM proteze";

        return genericRepo.executeQuery(sql, rs -> {
            try {
                return new Proteze(
                        rs.getString("TIP_PROTEZA"),
                        rs.getString("CNP_TEHNICIAN"),
                        rs.getInt("COD_CONSULTATIE")
                );
            } catch (Exception e) {
                return null;
            }
        });
    }
}
