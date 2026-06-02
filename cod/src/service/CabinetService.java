package service;

import model.*;
import repository.*;
import java.util.*;

public class CabinetService {
    private final PacientRepository pacientRepo = new PacientRepository();
    private final MedicRepository medicRepo = new MedicRepository();
    private final AsistentRepository asistentRepo = new AsistentRepository();
    private final ProgramareRepository programareRepo = new ProgramareRepository();
    private final TratamentRepository tratamentRepo = new TratamentRepository();
    private final ProtezaRepository protezaRepo = new ProtezaRepository();
    private final RadiografieRepository radiografieRepo = new RadiografieRepository();
    private final UtilizareMaterialRepository utilizareMaterialRepo = new UtilizareMaterialRepository();
    private final ConsultatieRepository consultatieRepo = new ConsultatieRepository();
    private final AuditService audit = AuditService.getInstance();

    private static final List<Programare> listaProgramariCache = new java.util.ArrayList<>();

    public CabinetService() {
        try {
            listaProgramariCache.clear();
            List<Programare> dinBazaDeDate = programareRepo.findAll();

            System.out.println("[VERIFICARE CONEXIUNE] Am interogat Oracle. Finder-ul a returnat exact "
                    + (dinBazaDeDate != null ? dinBazaDeDate.size() : "NULL") + " randuri.");

            if (dinBazaDeDate != null) {
                listaProgramariCache.addAll(dinBazaDeDate);
            }
        } catch (Exception e) {
            System.out.println("[CONEXIUNE PICATA] Eroare directa la citirea tabelei: " + e.getMessage());
        }
    }

    private boolean existaCnpInSistem(String cnp) {
        if (pacientRepo.findByCnp(cnp) != null) return true;
        if (medicRepo.findByCnp(cnp) != null) return true;
        if (asistentRepo.findByCnp(cnp) != null) return true;
        return false;
    }

    public void adaugaPacient(Pacient p) {
        if (existaCnpInSistem(p.getCnp())) {
            System.out.println("EROARE: Persoana cu CNP-ul " + p.getCnp() + " exista deja!");
            return;
        }
        pacientRepo.insert(p);
        audit.logAction("adauga_pacient");
    }

    public void afiseazaTotiPacientii() {
        audit.logAction("afiseaza_toti_pacientii");
        List<Pacient> pacienti = pacientRepo.findAll();
        if (pacienti.isEmpty()) System.out.println("Nu exista pacienti in baza de date.");
        else pacienti.forEach(System.out::println);
    }

    public void actualizeazaTelefonPacient(String cnp, String tel) {
        pacientRepo.updateTelefon(cnp, tel);
        audit.logAction("actualizeaza_telefon_pacient");
    }

    public void cautaPacientDupaCNP(String cnp) {
        Pacient p = pacientRepo.findByCnp(cnp);
        if (p != null) {
            System.out.println("Pacient gasit: " + p);
            audit.logAction("cauta_pacient_dupa_cnp");
        } else {
            System.out.println("Nu exista pacient cu acest CNP.");
        }
    }

    public Pacient getPacientDupaNume(String nume) {
        return pacientRepo.findAll().stream()
                .filter(p -> p.getNume().trim().equalsIgnoreCase(nume.trim()))
                .findFirst()
                .orElse(null);
    }

    public Pacient getPacientDupaCnp(String cnp) {
        return pacientRepo.findByCnp(cnp);
    }

    public void stergePacient(String cnp) {
        try {
            programareRepo.deleteByPacientCnp(cnp);

            pacientRepo.deleteByCnp(cnp);

            listaProgramariCache.removeIf(p -> p != null &&
                    p.getPacient() != null &&
                    p.getPacient().getCnp().trim().equals(cnp.trim()));

            System.out.println("[SISTEM] Stergerea in cascada a reusit cu succes (Oracle + RAM)!");
        } catch (Exception e) {
            System.err.println("Eroare la procesul de stergere: " + e.getMessage());
        }
    }

    public List<Programare> getProgramariPacient(String cnpPacient) {
        return listaProgramariCache.stream()
                .filter(p -> p != null &&
                        p.getPacient() != null &&
                        p.getPacient().getCnp() != null &&
                        p.getPacient().getCnp().trim().equals(cnpPacient.trim()))
                .toList();
    }

    public boolean seSuprapuneProgramarea(String data, String ora, String cnpMedic, String cnpPacient) {
        return listaProgramariCache.stream()
                .anyMatch(p -> {
                    if (p == null || p.getData() == null || p.getOra() == null) return false;
                    if (p.getMedic() == null || p.getMedic().getCnp() == null) return false;
                    if (p.getPacient() == null || p.getPacient().getCnp() == null) return false;

                    String dataDinDB = p.getData().trim();
                    String oraDinDB = p.getOra().trim();
                    String cnpMedicDinDB = p.getMedic().getCnp().trim();
                    String cnpPacientDinDB = p.getPacient().getCnp().trim();

                    boolean acelasiTimp = dataDinDB.equals(data.trim()) && oraDinDB.equals(ora.trim());

                    if (acelasiTimp) {
                        boolean medicOcupat = cnpMedicDinDB.equals(cnpMedic.trim());

                        boolean pacientOcupat = cnpPacientDinDB.equals(cnpPacient.trim());

                        return medicOcupat || pacientOcupat;
                    }

                    return false;
                });
    }

    public void adaugaMedic(Medic m) {
        if (existaCnpInSistem(m.getCnp())) {
            System.out.println("EROARE: CNP existent!");
            return;
        }
        medicRepo.insert(m);
        audit.logAction("adauga_medic");
    }

    public Medic getMedicDupaNume(String nume) {
        return medicRepo.findAll().stream()
                .filter(m -> m.getNume().equalsIgnoreCase(nume))
                .findFirst().orElse(null);
    }

    public Medic getMedicDupaCnp(String cnp) {
        return medicRepo.findByCnp(cnp);
    }

    public void cautaMedicDupaSpecializare(Specializare specializare) {
        audit.logAction("cauta_medic_dupa_specializare");
        medicRepo.findAll().stream()
                .filter(m -> m.getSpecializare() == specializare)
                .forEach(System.out::println);
    }

    public void stergeMedic(String cnp) {
        medicRepo.deleteByCnp(cnp);
        audit.logAction("stergere_medic");
    }

    public boolean existaProgramareMedic(String data, String ora, String cnpMedic) {
        return programareRepo.findAll().stream()
                .anyMatch(p -> p.getData().trim().equals(data.trim()) &&
                        p.getOra().trim().equals(ora.trim()) &&
                        p.getMedic().getCnp().trim().equals(cnpMedic.trim()));
    }

    public boolean areMedicProgramariInZiua(String data, String cnpMedic) {
        return listaProgramariCache.stream()
                .anyMatch(p -> {
                    if (p == null || p.getData() == null || p.getMedic() == null || p.getMedic().getCnp() == null) return false;

                    String dataDinDB = p.getData().trim().toUpperCase(); // ex: "06-JUN-26" sau "2026-06-06"
                    String dataIntrodusa = data.trim().toUpperCase();    // ex: "2026-06-06"
                    String cnpDinDB = p.getMedic().getCnp().trim();

                    if (!cnpDinDB.equals(cnpMedic.trim())) return false;

                    if (dataDinDB.equals(dataIntrodusa)) return true;

                    // cazul in care Oracle intoarce formatul clasic "06-JUN-26"
                    // "2026-06-06" -> an: "26", luna: "06", zi: "06"
                    if (dataIntrodusa.matches("\\d{4}-\\d{2}-\\d{2}")) {
                        String[] parti = dataIntrodusa.split("-");
                        String anScurt = parti[0].substring(2); // "26"
                        String lunaNumar = parti[1];            // "06"
                        String zi = parti[2];                   // "06"

                        String lunaText = switch (lunaNumar) {
                            case "01" -> "JAN"; case "02" -> "FEB"; case "03" -> "MAR";
                            case "04" -> "APR"; case "05" -> "MAY"; case "06" -> "JUN";
                            case "07" -> "JUL"; case "08" -> "AUG"; case "09" -> "SEP";
                            case "10" -> "OCT"; case "11" -> "NOV"; case "12" -> "DEC";
                            default -> "";
                        };

                        String formatOracle = zi + "-" + lunaText + "-" + anScurt; // "06-JUN-26"
                        return dataDinDB.contains(formatOracle) || dataDinDB.equals(formatOracle);
                    }

                    return false;
                });
    }

    public void anuleazaProgramareSpecificata(String data, String ora, String cnpPacient) {
        programareRepo.deleteSpecifica(data, ora, cnpPacient);

        listaProgramariCache.removeIf(p -> p != null &&
                p.getData().trim().equalsIgnoreCase(data.trim()) &&
                p.getOra().trim().equalsIgnoreCase(ora.trim()) &&
                p.getPacient().getCnp().trim().equalsIgnoreCase(cnpPacient.trim()));

        audit.logAction("anulare_programare_specifica");
    }

    // --- METODE PENTRU ASISTENȚI ---

    public void adaugaAsistent(Asistent a) {
        if (existaCnpInSistem(a.getCnp())) {
            System.out.println("EROARE: CNP existent!");
            return;
        }
        asistentRepo.insert(a);
        audit.logAction("adauga_asistent");
    }

    public Asistent getAsistentDupaNume(String nume) {
        return asistentRepo.findAll().stream()
                .filter(a -> a.getNume().equalsIgnoreCase(nume))
                .findFirst().orElse(null);
    }

    public Asistent getAsistentDupaCnp(String cnp) {
        return asistentRepo.findByCnp(cnp);
    }

    public void creeazaProgramare(Programare p) {
        programareRepo.insert(p);
        listaProgramariCache.add(p);
        audit.logAction("creare_programare");
    }

    public void afiseazaProgramari() {
        audit.logAction("afiseaza_programari");
        System.out.println("Se afiseaza programarile din baza de date...");
        List<Programare> programari = programareRepo.findAll();

        if (programari == null || programari.isEmpty()) {
            System.out.println("Nu exista programari inregistrate in baza de date.");
        } else {
            for (Programare p : programari) {
                System.out.println(p);
            }
        }
    }

    public void afiseazaIstoricPacient(String cnp) {
        List<Programare> istoric = programareRepo.findByPacientCnp(cnp);
        if (istoric.isEmpty()) {
            System.out.println("Nu exista istoric pentru CNP: " + cnp);
        } else {
            System.out.println("--- ISTORIC PACIENT ---");
            istoric.forEach(System.out::println);
        }
        audit.logAction("vizualizare_istoric");
    }

    public void anuleazaProgramare(Pacient p) {
        if (p != null) {
            programareRepo.deleteByPacientCnp(p.getCnp());
            audit.logAction("anuleaza_programare");
        } else {
            System.out.println("Eroare: Pacientul nu este valid.");
        }
    }

    public void adaugaProteza(Proteze p) {
        protezaRepo.insert(p);
        audit.logAction("adauga_proteza");
    }

    public void afiseazaToateProtezele() {
        audit.logAction("afiseaza_toate_protezele");
        List<Proteze> proteze = protezaRepo.findAll();
        if (proteze.isEmpty()) {
            System.out.println("Nu exista proteze inregistrate.");
        } else {
            proteze.forEach(System.out::println);
        }
    }

    public void adaugaRadiografie(Radiografie r) {
        radiografieRepo.insert(r);
        audit.logAction("adauga_radiografie");
    }

    public void afiseazaToateRadiografiile() {
        audit.logAction("afiseaza_toate_radiografiile");
        List<Radiografie> radiografii =  radiografieRepo.findAll();
        if (radiografii.isEmpty()) {
            System.out.println("Nu exista radiografii inregistrate.");
        } else  {
            radiografii.forEach(System.out::println);
        }
    }

    public void inregistreazaUtilizareMaterial(UtilizareMaterial um) {
        utilizareMaterialRepo.insert(um);
        audit.logAction("inregistreaza_utilizare_material");
    }

    public void afiseazaToateUtilizarile() {
        audit.logAction("afiseaza_toate_utilizarile");
        List<UtilizareMaterial> utilizareMaterial = utilizareMaterialRepo.findAll();
        if (utilizareMaterial.isEmpty()) {
            System.out.println("Nu exista nicio utilizare de materiale inregisrata.");
        } else {
            utilizareMaterial.forEach(System.out::println);
        }
    }

    public void adaugaTratament(Tratament t) {
        tratamentRepo.insert(t);
        audit.logAction("adauga_tratament");
    }

    public void afiseazaToateTratamentele() {
        audit.logAction("afiseaza_toate_tratamentele");
        List<Tratament> tratamentele = tratamentRepo.findAll();
        if (tratamentele.isEmpty()) {
            System.out.println("Nu exista tratamentele inregistrate.");
        } else {
            tratamentele.forEach(System.out::println);
        }
    }

    public void adaugaConsultatie(Consultatie c) {
        consultatieRepo.insert(c);
        audit.logAction("adauga_consultatie");
    }
    public void afiseazaToateConsulatiile() {
        audit.logAction("afiseaza_toate_consulatiile");
        List<Consultatie> consultatii = consultatieRepo.findAll();
        if (consultatii.isEmpty()) {
            System.out.println("Nu exista consulatii inregistrate.");
        } else {
            consultatii.forEach(System.out::println);
        }
    }

    public Consultatie getConsultatieDupaId(int id) {
        return consultatieRepo.findById(id);
    }

}