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
                .filter(p -> p.getNume().equalsIgnoreCase(nume))
                .findFirst().orElse(null);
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

    public void creeazaProgramare(Programare p) {
        programareRepo.insert(p);
        audit.logAction("creeaza_programare");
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

}