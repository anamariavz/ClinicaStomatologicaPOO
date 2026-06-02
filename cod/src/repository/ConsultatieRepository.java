package repository;

import model.Consultatie;
import model.Medic;

import java.util.List;

public class ConsultatieRepository {
    @SuppressWarnings("unchecked")
    private final GenericRepository<Consultatie> genericRepo = (GenericRepository<Consultatie>) GenericRepository.getInstance();
    public void insert(Consultatie c) {
        String sql = "INSERT INTO consultatie (COD_CONSULTATIE, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie) " +
                "VALUES (?, ?, ?, ?, ?)";

        java.sql.Date dataSql = null;
        try {
            if (c.getData() != null) {
                dataSql = java.sql.Date.valueOf(c.getData().trim());
            }
        } catch (IllegalArgumentException e) {
            System.err.println("Eroare format dată în Consultație! Folosește YYYY-MM-DD.");
        }

        genericRepo.executeUpdate(
                sql,
                c.getCodConsultatie(),
                dataSql,
                c.getDiagnostic(),
                c.getMedic() != null ? c.getMedic().getCnp() : null,
                c.getTipConsultatie()
        );
    }

    public Consultatie findById(int id) {
        String sql = "SELECT * FROM consultatie WHERE COD_CONSULTATIE = ?";

        List<Consultatie> rezultate = genericRepo.executeQuery(sql, rs -> {
            try {
                return new Consultatie(
                        rs.getInt("COD_CONSULTATIE"),
                        rs.getString("Data_Consultatie"),
                        rs.getString("Diagnostic"),
                        null,
                        rs.getString("Tip_Consultatie")
                );
            } catch (Exception e) {
                System.err.println("Eroare la mapare findById consultatie: " + e.getMessage());
                return null;
            }
        }, id);

        return rezultate.isEmpty() ? null : rezultate.get(0);
    }

    public List<Consultatie> findAll() {
        String sql = "SELECT c.Cod_Consultatie, c.Data_Consultatie, c.Diagnostic, c.Tip_Consultatie, " +
                "       m.Nume as med_nume, m.Prenume as med_prenume " +
                "FROM consultatie c " +
                "LEFT JOIN medic m ON c.CNP_Medic = m.CNP_Medic";

        return genericRepo.executeQuery(sql, rs -> {
            try {
                Medic medic = new Medic(
                        null,
                        rs.getString("med_nume"),
                        rs.getString("med_prenume"),
                        null
                );

                Consultatie c = new Consultatie(
                        rs.getInt("Cod_Consultatie"),
                        rs.getString("Data_Consultatie"),
                        rs.getString("Diagnostic"),
                        medic,
                        rs.getString("Tip_Consultatie")
                );

                return c;
            } catch (Exception e) {
                System.err.println("Eroare la mapare findAll consultatii: " + e.getMessage());
                return null;
            }
        });
    }
}
