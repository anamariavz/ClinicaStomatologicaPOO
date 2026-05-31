package repository;

import model.Medic;
import model.Specializare;

import java.sql.*;
import java.util.List;
public class MedicRepository {
    @SuppressWarnings("unchecked")
    private final GenericRepository<Medic> genericRepo = (GenericRepository<Medic>) GenericRepository.getInstance();

    // 1. CREATE - Adaugare medic
    public void insert(Medic m) {
        String sql = "INSERT INTO medic (CNP_Medic, Nume, Prenume, Specializare) VALUES (?, ?, ?, ?)";

        genericRepo.executeUpdate(
                sql,
                m.getCnp(),
                m.getNume(),
                m.getPrenume(),
                m.getSpecializare().toString()
        );
    }

    // 2. READ - Preluare toti medicii
    public List<Medic> findAll() {
        String sql = "SELECT * FROM medic";

        return genericRepo.executeQuery(sql, rs -> {
            try {
                String specStr = rs.getString("Specializare");
                Specializare spec = (specStr != null) ? Specializare.valueOf(specStr.trim().toUpperCase()) : null;

                return new Medic(
                        rs.getString("CNP_Medic"),
                        rs.getString("Nume"),
                        rs.getString("Prenume"),
                        spec
                );
            } catch (Exception e) {
                return null;
            }
        });
    }

    public void updateSpecializare(String cnp, Specializare nouaSpec) {
        String sql = "UPDATE medic SET Specializare = ? WHERE CNP_Medic = ?";

        genericRepo.executeUpdate(sql, nouaSpec.toString(), cnp, cnp);
        System.out.println("Specializarea actualizata cu succes!");
    }

    // 4. DELETE - Stergere medic
    public void deleteByCnp(String cnp) {
        String sql = "DELETE FROM medic WHERE CNP_Medic = ?";

        genericRepo.executeUpdate(sql, cnp);
        System.out.println("Medicul a fost eliminat cu succes, alaturi de toate legaturile aferente!");
    }

    public Medic findByCnp(String cnp) {
        String sql = "SELECT * FROM medic WHERE CNP_Medic = ?";

        List<Medic> rezultate = genericRepo.executeQuery(sql, rs -> {
            try{
                String specStr = rs.getString("Specializare");
                Specializare spec = (specStr != null) ? Specializare.valueOf(specStr.trim().toUpperCase()) : null;

                return new Medic(
                        rs.getString("CNP_Medic"),
                        rs.getString("Nume"),
                        rs.getString("Prenume"),
                        spec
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
