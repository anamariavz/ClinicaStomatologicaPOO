package repository;

import model.Asistent;
import model.Medic;
import model.Pacient;
import model.Programare;
import java.util.List;

public class ProgramareRepository {

    private final PacientRepository pacientRepo = new PacientRepository();
    private final MedicRepository medicRepo = new MedicRepository();
    private final AsistentRepository asistentRepo = new AsistentRepository();

    @SuppressWarnings("unchecked")
    private final GenericRepository<Programare> genericRepo = (GenericRepository<Programare>) GenericRepository.getInstance();

    public void insert(Programare p) {
        String sql = "INSERT INTO programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status) VALUES (?, ?, ?, ?, ?, ?)";

        java.sql.Date dataSql = null;
        try {
            if (p.getData() != null) {
                dataSql = java.sql.Date.valueOf(p.getData().trim());
            }
        } catch (IllegalArgumentException e) {
            System.err.println("Eroare format dată programare!");
        }
        try {
            genericRepo.executeUpdate(
                    sql,
                    dataSql,
                    p.getOra(),
                    p.getPacient().getCnp(),
                    p.getAsistent().getCnp(),
                    p.getMedic().getCnp(),
                    p.getStatus()
            );
        } catch (Exception e) {
        }
    }

    public List<Programare> findAll() {
        String sql = "SELECT p.Data_Programare, p.Ora_Programare, p.Status, p.CNP_Pacient, p.CNP_Medic, " +
                "       pac.Nume as pac_nume, pac.Prenume as pac_prenume, pac.Telefon, " +
                "       med.Nume as med_nume, med.Prenume as med_prenume, " +
                "       asist.Nume as asist_nume, asist.Prenume as asist_prenume " +
                "FROM programare p " +
                "LEFT JOIN pacient pac ON p.CNP_Pacient = pac.CNP_Pacient " +
                "LEFT JOIN medic med ON p.CNP_Medic = med.CNP_Medic " +
                "LEFT JOIN asistent asist ON p.CNP_Asistent = asist.CNP_Asistent " +
                "ORDER BY p.Data_Programare DESC";

        return genericRepo.executeQuery(sql, rs -> {
            try {
                Pacient pacient = new Pacient(
                        rs.getString("CNP_Pacient"),
                        rs.getString("pac_nume"),
                        rs.getString("pac_prenume"),
                        rs.getString("Telefon")
                );

                Medic medic = new Medic(
                        rs.getString("CNP_Medic"),
                        rs.getString("med_nume"),
                        rs.getString("med_prenume"),
                        null
                );

                Asistent asistent = null;
                if (rs.getString("asist_nume") != null) {
                    asistent = new Asistent(
                            null,
                            rs.getString("asist_nume"),
                            rs.getString("asist_prenume")
                    );
                }

                return new Programare(
                        rs.getString("Data_Programare"),
                        rs.getString("Ora_Programare"),
                        asistent,
                        medic,
                        pacient,
                        rs.getString("Status")
                );
            } catch (Exception e) {
                System.err.println("Eroare la mapare findAll programari: " + e.getMessage());
                return null;
            }
        });
    }

    public List<Programare> findByPacientCnp(String cnp) {
        String sql = "SELECT p.Data_Programare, p.Ora_Programare, p.Status, p.CNP_Medic, " +
                "       pac.Nume as pac_nume, pac.Prenume as pac_prenume, pac.Telefon, " +
                "       med.Nume as med_nume, med.Prenume as med_prenume, " +
                "       asist.Nume as asist_nume, asist.Prenume as asist_prenume " +
                "FROM programare p " +
                "LEFT JOIN pacient pac ON p.CNP_Pacient = pac.CNP_Pacient " +
                "LEFT JOIN medic med ON p.CNP_Medic = med.CNP_Medic " +
                "LEFT JOIN asistent asist ON p.CNP_Asistent = asist.CNP_Asistent " +
                "WHERE p.CNP_Pacient = ? " +
                "ORDER BY p.Data_Programare DESC";

        return genericRepo.executeQuery(sql, rs -> {
            try {
                Pacient pacient = new Pacient(
                        cnp,
                        rs.getString("pac_nume"),
                        rs.getString("pac_prenume"),
                        rs.getString("Telefon")
                );

                Medic medic = new Medic(
                        rs.getString("CNP_Medic"),
                        rs.getString("med_nume"),
                        rs.getString("med_prenume"),
                        null
                );

                Asistent asistent = null;
                if (rs.getString("asist_nume") != null) {
                    asistent = new Asistent(
                            null,
                            rs.getString("asist_nume"),
                            rs.getString("asist_prenume")
                    );
                }

                return new Programare(
                        rs.getString("Data_Programare"),
                        rs.getString("Ora_Programare"),
                        asistent,
                        medic,
                        pacient,
                        rs.getString("Status")
                );
            } catch (Exception e) {
                System.err.println("Eroare la mapare findByPacientCnp: " + e.getMessage());
                return null;
            }
        }, cnp);
    }

    public void deleteByPacientCnp(String cnp) {
        String sql = "DELETE FROM programare WHERE CNP_Pacient = ?";
        genericRepo.executeUpdate(sql, cnp);
        System.out.println("Programarea a fost stearsa din baza de date.");
    }

    public void deleteSpecifica(String data, String ora, String cnpPacient) {
        String sql = "DELETE FROM programare WHERE " +
                "DATA_PROGRAMARE = TO_DATE(?, 'YYYY-MM-DD HH24:MI:SS') " +
                "AND ORA_PROGRAMARE = ? " +
                "AND CNP_Pacient = ?";

        genericRepo.executeUpdate(sql, data.trim(), ora.trim(), cnpPacient.trim());
        System.out.println("✅ [ORACLE] Comanda DELETE a fost salvata definitiv pe disc.");
    }

}