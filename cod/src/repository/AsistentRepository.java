package repository;

import model.Asistent;
import java.sql.*;
import java.util.List;

public class AsistentRepository {
    @SuppressWarnings("unchecked")
    private final GenericRepository<Asistent> genericRepo = (GenericRepository<Asistent>) GenericRepository.getInstance();

    public void insert(Asistent a) {
        String sql = "INSERT INTO asistent (CNP_Asistent, Nume, Prenume) VALUES (?, ?, ?)";
        genericRepo.executeUpdate(
                sql,
                a.getCnp(),
                a.getNume(),
                a.getPrenume()
        );
    }

    public List<Asistent> findAll() {
        String sql = "SELECT * FROM asistent";

        return genericRepo.executeQuery(sql, rs -> {
            try {
                return new Asistent(
                        rs.getString("CNP_Asistent"),
                        rs.getString("Nume"),
                        rs.getString("Prenume")
                );
            } catch (Exception e) {
                return null;
            }
        });
    }

    public Asistent findByCnp(String cnp) {
        String sql = "SELECT * FROM asistent WHERE CNP_Asistent = ?";

        List<Asistent> rezultate = genericRepo.executeQuery(sql, rs -> {
            try {
                return new Asistent(
                        rs.getString("CNP_Asistent"),
                        rs.getString("Nume"),
                        rs.getString("Prenume")
                );
            } catch (Exception e) {
                return null;
            }
        }, cnp);

        if (rezultate != null && !rezultate.isEmpty()) {
            return rezultate.get(0);
        }
        return null;
    }
}