package service;

import java.io.FileWriter;
import java.io.IOException;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

public class AuditService {
    private static AuditService instance;
    private final String filePath = "audit.csv";

    private AuditService() {} // constructor privat specific Singleton

    // metoda de acces a instantei
    public static AuditService getInstance() {
        if (instance == null) {
            instance = new AuditService();
        }
        return instance;
    }

    public void logAction(String actionName) {
        try (FileWriter writer = new FileWriter(filePath, true)) {
            LocalDateTime now = LocalDateTime.now();
            DateTimeFormatter formatter = DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm:ss");
            writer.append(actionName)
                    .append(" | ")
                    .append(now.format(formatter))
                    .append("\n");
        } catch (IOException e) {
            System.out.println("Eroare la scrierea auditului: " + e.getMessage());
        }
    }
}
