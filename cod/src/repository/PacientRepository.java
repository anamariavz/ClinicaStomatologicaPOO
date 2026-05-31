package repository;

import config.DatabaseConfiguration;
import model.Pacient;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class PacientRepository {

    @SuppressWarnings("unchecked")
    private final GenericRepository<Pacient> genericRepo = (GenericRepository<Pacient>) GenericRepository.getInstance();

    // 1. CREATE - Adaugare pacient
    public void insert(Pacient p) {
        String sql = "INSERT INTO pacient (CNP_Pacient, Nume, Prenume, Telefon) VALUES (?, ?, ?, ?)";

        genericRepo.executeUpdate(
                sql,
                p.getCnp(),
                p.getNume(),
                p.getPrenume(),
                p.getNumarTelefon()
        );
        System.out.println("Pacient adaugat cu succes!");
    }

    // 2. READ - Preluare toti pacientii
    public List<Pacient> findAll() {
        String sql = "SELECT * FROM pacient";

        return genericRepo.executeQuery(sql, rs -> {
            try {
                return new Pacient(
                        rs.getString("CNP_Pacient"),
                        rs.getString("Nume"),
                        rs.getString("Prenume"),
                        rs.getString("Telefon")
                );
            } catch (Exception e) {
                return null;
            }
        });
    }

    // 3. UPDATE - Actualizare telefon
    public void updateTelefon(String cnp, String noulTelefon) {
        String sql = "UPDATE pacient SET Telefon = ? WHERE CNP_Pacient = ?";

        genericRepo.executeUpdate(sql, noulTelefon, cnp);
        System.out.println("Numarul de telefon actualizat cu succes!");
    }

    // 4. DELETE - Stergere pacient
    public void deleteByCnp(String cnp) {
        String sql = "DELETE FROM pacient WHERE CNP_Pacient = ?";

        genericRepo.executeUpdate(sql, cnp);
        System.out.println("Pacientul a fost sters din baza de date!");
    }

    public Pacient findByCnp(String cnp) {
        String sql = "SELECT * FROM pacient WHERE CNP_Pacient = ?";

        List<Pacient> rezultate = genericRepo.executeQuery(sql, rs -> {
            try {
                return new Pacient(
                        rs.getString("CNP_Pacient"),
                        rs.getString("Nume"),
                        rs.getString("Prenume"),
                        rs.getString("Telefon")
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