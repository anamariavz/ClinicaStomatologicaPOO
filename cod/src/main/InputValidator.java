package main;

import java.util.Scanner;

public class InputValidator {

    private static final Scanner scanner = new Scanner(System.in);

    public static int citesteInt(String mesaj) {
        while (true) {
            System.out.print(mesaj);
            String input = scanner.nextLine().trim();
            try {
                int val = Integer.parseInt(input);
                if (val < 0) {
                    System.out.println("Eroare: introdu un numar pozitiv.");
                    continue;
                }
                return val;
            } catch (NumberFormatException e) {
                System.out.println("Eroare: \"" + input + "\" nu este un numar intreg valid.");
            }
        }
    }

    public static String citesteCNP(String mesaj) {
        while (true) {
            System.out.print(mesaj);
            String input = scanner.nextLine().trim();
            if (input.matches("\\d{13}")) {
                return input;
            }
            System.out.println("Eroare: CNP-ul trebuie sa contina exact 13 cifre.");
        }
    }

    public static String citesteData(String mesaj) {
        while (true) {
            System.out.print(mesaj);
            String input = scanner.nextLine().trim();
            if (input.matches("\\d{4}-(0[1-9]|1[0-2])-(0[1-9]|[12]\\d|3[01])")) {
                return input;
            }
            System.out.println("Eroare: formatul datei trebuie sa fie YYYY-MM-DD (ex: 2026-05-15).");
        }
    }

    public static String citesteOra(String mesaj) {
        while (true) {
            System.out.print(mesaj);
            String input = scanner.nextLine().trim();
            if (input.matches("([01]\\d|2[0-3]):[0-5]\\d")) {
                return input;
            }
            System.out.println("Eroare: formatul orei trebuie sa fie HH:MM (ex: 14:00).");
        }
    }

    public static String citesteNume(String mesaj) {
        while (true) {
            System.out.print(mesaj);
            String input = scanner.nextLine().trim();
            if (input.isEmpty()) {
                System.out.println("Eroare: campul nu poate fi gol.");
            } else if (!input.matches("[a-zA-Z\\s\\-]+")) {
                System.out.println("Eroare: numele poate contine doar litere, spatii si cratima.");
            } else {
                return input;
            }
        }
    }

    public static String citesteText(String mesaj) {
        while (true) {
            System.out.print(mesaj);
            String input = scanner.nextLine().trim();
            if (input.isEmpty()) {
                System.out.println("Eroare: campul nu poate fi gol.");
            } else {
                return input;
            }
        }
    }

    public static String citesteTelefon(String mesaj) {
        while (true) {
            System.out.print(mesaj);
            String input = scanner.nextLine().trim();
            if (input.matches("07\\d{8}")) {
                return input;
            }
            System.out.println("Eroare: numarul de telefon trebuie sa fie de forma 07XXXXXXXX (10 cifre).");
        }
    }

    public static String citesteOptiune() {
        return scanner.nextLine().trim();
    }
}