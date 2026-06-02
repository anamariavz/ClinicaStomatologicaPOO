package main;

import model.*;
import service.CabinetService;
import service.AuditService;

import java.util.List;

public class Main {
    private static final CabinetService service = new CabinetService();
    private static final AuditService auditService = AuditService.getInstance();

    public static void main(String[] args) {
        String option = "-1";

        while (!option.equals("0")) {
            System.out.println("\n--- Sistem Gestiune Cabinet Stomatologic ---");
            System.out.println("1. Gestiune pacienti");
            System.out.println("2. Gestiune personal medical");
            System.out.println("3. Programari, Consultatii, Radiografii");
            System.out.println("4. Tratamente, Proteze, Materiale");
            System.out.println("0. Iesire");
            System.out.print("Selectati categoria: ");

            option = InputValidator.citesteOptiune();
            auditService.logAction("meniu_principal_optiunea_" + option);

            switch (option) {
                case "1" -> meniuPacienti();
                case "2" -> meniuPersonal();
                case "3" -> meniuProgramari();
                case "4" -> meniuTratamente();
                case "0" -> System.out.println("Aplicatia se inchide...");
                default  -> System.out.println("Optiune invalida!");
            }
        }
    }

    // SUBMENIU 1: PACIENTI

    private static void meniuPacienti() {
        boolean running = true;
        while (running) {
            System.out.println("\n-- Gestiune Pacienti --\n");
            System.out.println("1. Adauga Pacient");
            System.out.println("2. Afiseaza toti pacientii");
            System.out.println("3. Editeaza nr telefon pacient");
            System.out.println("4. Cauta Pacient dupa CNP");
            System.out.println("5. Afiseaza Istoric Medical Pacient");
            System.out.println("6. Stergere Pacient");
            System.out.println("0. Inapoi");
            System.out.print("Selectati optiunea: ");
            String subOpt = InputValidator.citesteOptiune();

            switch (subOpt) {
                case "1" -> {
                    String cnp = InputValidator.citesteCNP("Introdu CNP (13 cifre): ");
                    String nume = InputValidator.citesteNume("Introdu Nume: ");
                    String prenume = InputValidator.citesteNume("Introdu Prenume: ");
                    String tel = InputValidator.citesteTelefon("Introdu Telefon: ");

                    service.adaugaPacient(new Pacient(cnp, nume, prenume, tel));
                }
                case "2" -> {
                    service.afiseazaTotiPacientii();
                }
                case "3" -> {
                    String cnpU = InputValidator.citesteCNP("Introdu CNP pacient: ");

                    Pacient pacientExistent = service.getPacientDupaCnp(cnpU);

                    if (pacientExistent != null) {
                        String tU = InputValidator.citesteTelefon("Introdu noul telefon: ");
                        service.actualizeazaTelefonPacient(cnpU, tU);
                        System.out.println("Numarul de telefon a fost actualizat cu succes!");
                    } else {
                        System.out.println("Operatiunea de actualizare a fost anulata! Verificati daca pacientul exista in baza de date");
                    }
                }
                case "4" -> {
                    String cnp = InputValidator.citesteCNP("Introdu CNP pentru cautare: ");
                    service.cautaPacientDupaCNP(cnp);
                }
                case "5" -> {
                    String cnp = InputValidator.citesteCNP("Introdu CNP Pacient pentru istoric medical: ");
                    service.afiseazaIstoricPacient(cnp);
                }
                case "6" -> {
                    String cnp = InputValidator.citesteCNP("Introdu CNP-ul pacientului pe care vrei sa il STERGI: ");
                    Pacient pacientExistent = service.getPacientDupaCnp(cnp);

                    if (pacientExistent != null) {
                        service.stergePacient(cnp);
                        System.out.println("Pacientul " + pacientExistent.getNume() + " si toate programarile sale au fost sterse cu succes!");
                    } else {
                        System.out.println("Eroare: Nu exista niciun pacient cu acest CNP in baza de date.");
                    }
                }
                case "0" -> {
                    running = false;
                    System.out.println("Revenire la meniul principal...");
                }
                default -> System.out.println("Optiune invalida!");
            }
        }
    }

    // SUBMENIU 2: PERSONAL MEDICAL

    private static void meniuPersonal() {
        boolean running = true;
        while (running) {
            System.out.println("\n-- Gestiune Personal Medical --\n");
            System.out.println("1. Adauga Medic");
            System.out.println("2. Adauga Asistent");
            System.out.println("3. Cauta Medic dupa Specializare");
            System.out.println("4. Stergere Medic");
            System.out.println("0. Inapoi");
            System.out.print("Selectati optiunea: ");
            String subOpt = InputValidator.citesteOptiune();

            switch (subOpt) {
                case "1" -> {
                    String cnpMedic = InputValidator.citesteCNP("Introdu CNP: ");
                    Medic medicExistent = service.getMedicDupaCnp(cnpMedic);

                    if (medicExistent == null) {
                        String numeMedic = InputValidator.citesteNume("Introdu Nume: ");
                        String prenumeMedic = InputValidator.citesteNume("Introdu Prenume: ");

                        Specializare[] specializari = Specializare.values();
                        System.out.println("Selecteaza Specializarea:");
                        for (int i = 0; i < specializari.length; i++)
                            System.out.println((i + 1) + ". " + specializari[i].getNume());
                        int idxSpec = InputValidator.citesteInt("Optiunea: ") - 1;
                        service.adaugaMedic(new Medic(cnpMedic, numeMedic, prenumeMedic, specializari[idxSpec]));

                        System.out.println("Medicul a fost adaugat cu succes!");
                    } else {
                        System.out.println("Exista deja un medic cu acest CNP! Adaugarea a fost respinsa!");
                    }
                }
                case "2" -> {
                    String cnpAsistent = InputValidator.citesteCNP("Introdu CNP: ");
                    Asistent asitentExistent = service.getAsistentDupaCnp(cnpAsistent);
                    if (asitentExistent == null) {
                        String numeAsistent = InputValidator.citesteNume("Introdu Nume: ");
                        String prenumeAsistent = InputValidator.citesteNume("Introdu Prenume: ");

                        service.adaugaAsistent(new Asistent(cnpAsistent, numeAsistent, prenumeAsistent));
                        System.out.println("Asistentul a fost adaugat cu succes!");
                    } else {
                        System.out.println("Exista deja un asistent cu acest CNP! Adaugarea a fost respinsa!");
                    }

                }
                case "3" -> {
                    Specializare[] specs = Specializare.values();
                    System.out.println("Alege specializarea:");
                    for (int i = 0; i < specs.length; i++)
                        System.out.println((i + 1) + ". " + specs[i].getNume());

                    int sel = InputValidator.citesteInt("Optiunea: ") - 1;
                    service.cautaMedicDupaSpecializare(specs[sel]);
                }
                case "4" -> {
                    String cnp = InputValidator.citesteCNP("Introdu CNP-ul medicului pe care vrei sa il STERGI: ");
                    Medic medicExistent = service.getMedicDupaCnp(cnp);

                    if (medicExistent != null) {
                        service.stergeMedic(cnp);
                        System.out.println("Medicul " + medicExistent.getNume() + " a fost sters cu succes, alaturi de toate legaturile aferente!");
                    } else {
                        System.out.println("Eroare: Nu exista niciun medic cu acest CNP in baza de date.");
                    }
                }
                case "0" -> {
                    running = false;
                    System.out.println("Revenire la meniul principal...");
                }
                default -> System.out.println("Optiune invalida!");
            }
        }
    }

    // SUBMENIU 3: PROGRAMARI SI CONSULTATII

    private static void meniuProgramari() {
        boolean running = true;
        while (running) {
            System.out.println("\n-- Programari, Consultatii si Radiografii --\n");
            System.out.println("!!ATENTIE!! Inainte de a inregistra o radiografie consultatia aferenta trebuie sa existe in baza de date.\n");
            System.out.println("1. Creeaza Programare");
            System.out.println("2. Afiseaza Programari");
            System.out.println("3. Anuleaza Programarea");
            System.out.println("4. Adauga radiografie pacient");
            System.out.println("5. Afiseaza toate radiografiile");
            System.out.println("6. Adauga o consultatie");
            System.out.println("7. Afiseaza toate consultatiile");
            System.out.println("0. Inapoi");
            System.out.print("Selectati optiunea: ");
            String subOpt = InputValidator.citesteOptiune();

            switch (subOpt) {
                case "1" -> {
                    String d = InputValidator.citesteData("Introdu Data (ex: 2026-05-15): ");
                    String o = InputValidator.citesteOra("Introdu Ora (ex: 14:00): ");

                    String numePacient = InputValidator.citesteNume("Introdu Nume Pacient: ");
                    String numeMedic = InputValidator.citesteNume("Introdu Nume Medic: ");
                    String numeAsistent = InputValidator.citesteNume("Introdu Nume Asistent: ");

                    Pacient p = service.getPacientDupaNume(numePacient);
                    Medic   m = service.getMedicDupaNume(numeMedic);
                    Asistent a= service.getAsistentDupaNume(numeAsistent);

                    if (p != null && m != null && a != null) {

                        int totalInainte = service.getProgramariPacient(p.getCnp()).size();
                        System.out.println("Inainte de validare, Java vede " + totalInainte + " programari pentru acest pacient.");

                        if (service.seSuprapuneProgramarea(d, o, m.getCnp(), p.getCnp())) {
                            System.out.println("Eroare: Programarea nu poate fi creata! Data/Ora este deja ocupata.");
                        } else {
                            service.creeazaProgramare(new Programare(d, o, a, m, p, "confirmat"));
                            System.out.println("Programarea a fost creata cu succes!");
                        }

                    } else {
                        System.out.println("Eroare: Una dintre persoane nu a fost gasita in baza de date!");
                    }
                }
                case "2" -> {
                    service.afiseazaProgramari();
                }
                case "3" -> {
                    String nAnulare = InputValidator.citesteNume("Introdu numele pacientului pentru anulare: ");
                    Pacient pAnul = service.getPacientDupaNume(nAnulare);

                    if (pAnul != null) {
                        List<Programare> programariPacient = service.getProgramariPacient(pAnul.getCnp());

                        if (programariPacient.isEmpty()) {
                            System.out.println("Acest pacient nu are nicio programare activa.");
                        }
                        else if (programariPacient.size() == 1) {
                            Programare unica = programariPacient.get(0);
                            service.anuleazaProgramareSpecificata(unica.getData(), unica.getOra(), pAnul.getCnp());
                            System.out.println("Programarea unica a pacientului a fost anulata cu succes!");
                        }
                        else {
                            System.out.println("\n S-au gasit mai multe programari pentru pacientul " + pAnul.getNume() + ":");
                            for (int i = 0; i < programariPacient.size(); i++) {
                                Programare prog = programariPacient.get(i);
                                System.out.println((i + 1) + ". Data: " + prog.getData() + " | Ora: " + prog.getOra() + " | La Medicul: " + prog.getMedic().getNume());
                            }

                            int optiuneStergere = InputValidator.citesteInt("Selectati numarul programrii pe care doriti sa o stergeti: ");

                            if (optiuneStergere > 0 && optiuneStergere <= programariPacient.size()) {
                                Programare progDeSters = programariPacient.get(optiuneStergere - 1);

                                service.anuleazaProgramareSpecificata(progDeSters.getData(), progDeSters.getOra(), pAnul.getCnp());

                                System.out.println("Programarea selectata a fost anulata cu succes din baza de date!");
                            } else {
                                System.out.println("Optiune invalida! Operatiunea de anulare a fost abandonata.");
                            }
                        }
                    } else {
                        System.out.println("Eroare: Pacientul nu a fost gasit in baza de date!");
                    }
                }
                case "4" -> {
                    int codRad = InputValidator.citesteInt("Introdu Cod Radiografie: ");
                    String dataEfectuarii = InputValidator.citesteData("Introdu Data Efectuarii (ex: 2026-05-15): ");
                    int codCons = InputValidator.citesteInt("Introdu Cod Consultatie: ");

                    service.adaugaRadiografie(new Radiografie(codRad, dataEfectuarii, codCons));

                    System.out.println("Radiografia a fost inregistrata cu succes!");
                }
                case "5" -> {
                    service.afiseazaToateRadiografiile();
                }
                case "6" -> {
                    int codConsultatie = InputValidator.citesteInt("Introdu Cod Consultatie: ");
                    String data = InputValidator.citesteData("Introdu Data Consultatiei (ex: 2026-05-15): ");
                    String cnpMedic = InputValidator.citesteCNP("Introdu CNP-ul Medicului: ");

                    Medic medic = service.getMedicDupaCnp(cnpMedic);
                    if (medic != null) {

                        if (service.areMedicProgramariInZiua(data, cnpMedic)) {
                            String diagnostic = InputValidator.citesteText("Introdu Diagnosticul: ");
                            String tipConsultatie = InputValidator.citesteText("Introdu Tipul Consultatiei (ex: initiala/ulterioara): ");

                            service.adaugaConsultatie(new Consultatie(codConsultatie, data, diagnostic, medic, tipConsultatie));
                            System.out.println("Consultatia a fost inregistrata cu succes!");
                        } else {
                            System.out.println("Eroare: Dr. " + medic.getNume() + " nu are nicio programare inregistrata in data de " + data + ". Nu se poate adauga o consultatie!");
                        }

                    } else {
                        System.out.println("Eroare: medicul cu CNP-ul introdus nu a fost gasit!");
                    }
                }
                case "7" -> {
                    service.afiseazaToateConsulatiile();
                }
                case "0" -> {
                    running = false;
                    System.out.println("Revenire la meniul principal...");
                }
                default -> System.out.println("Optiune invalida!");
            }
        }
    }

    // SUBMENIU 4: TRATAMENTE SI MATERIALE

    private static void meniuTratamente() {
        boolean running = true;
        while (running) {
            System.out.println("\n-- Tratamente, Proteze si Materiale --\n");
            System.out.println("1. Inregistreaza un tratament");
            System.out.println("2. Afiseaza toate tratamentele");
            System.out.println("3. Adauga o proteza pentru un pacient");
            System.out.println("4. Afiseaza toate protezele");
            System.out.println("5. Inregistreaza utilizarea materialului pentru tratament");
            System.out.println("6. Afiseaza toate utilizarile de materiale");
            System.out.println("0. Inapoi");
            System.out.print("Selectati optiunea: ");
            String subOpt = InputValidator.citesteOptiune();

            switch (subOpt) {
                case "1" -> {
                    int codConsult = InputValidator.citesteInt("Introdu Cod Consultatie: ");
                    Consultatie consultatieExistenta = service.getConsultatieDupaId(codConsult);

                    if (consultatieExistenta != null) {
                        int codTratament = InputValidator.citesteInt("Introdu Cod Tratament: ");

                        String status = InputValidator.citesteText("Introdu Status (in_desfasurare/terminat): ");
                        String tipTratament = InputValidator.citesteText("Introdu Tip Tratament: ");
                        int costTratament = InputValidator.citesteInt("Introdu Cost Tratament: ");
                        int durata = InputValidator.citesteInt("Introdu Durata Tratament: ");

                        service.adaugaTratament(new Tratament(codTratament, codConsult, status, tipTratament, costTratament, durata));

                        System.out.println("Tratamentul a fost inregistrat cu succes!");
                    } else {
                        System.out.println("Eroare: Consultatia cu codul " + codConsult + " nu exista in baza de date! Trebuie sa adaugati intai consultatia (Meniul 3, optiunea 6).");
                    }
                }
                case "2" -> {
                    service.afiseazaToateTratamentele();
                }
                case "3" -> {
                    String tipProteza = InputValidator.citesteText("Introdu Tip Proteza: ");
                    String cnpTehnician = InputValidator.citesteCNP("Introdu CNP Tehnician responsabil: ");
                    int codConsultatie= InputValidator.citesteInt("Introdu Codul Consultatiei asociate: ");

                    service.adaugaProteza(new Proteze(tipProteza, cnpTehnician, codConsultatie));
                    System.out.println("Proteza a fost adaugata cu succes!");
                }
                case "4" -> {
                    service.afiseazaToateProtezele();
                }
                case "5" -> {
                    int codMaterial = InputValidator.citesteInt("Introdu Cod Material: ");
                    int codTratament1 = InputValidator.citesteInt("Introdu Cod Tratament: ");
                    String cantitatea = InputValidator.citesteText("Introdu cantitatea folosita: ");

                    service.inregistreazaUtilizareMaterial(new UtilizareMaterial(codMaterial, codTratament1, cantitatea));
                    System.out.println("Utilizarea materialului a fost inregistrata cu succes!");
                }
                case "6" -> {
                    service.afiseazaToateUtilizarile();
                }
                case "0" -> {
                    running = false;
                    System.out.println("Revenire la meniul principal...");
                }
                default -> System.out.println("Optiune invalida!");
            }
        }
    }
}