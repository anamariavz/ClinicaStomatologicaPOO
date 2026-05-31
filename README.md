# 🦷 Clinică Stomatologică — Sistem de Gestiune

![Java](https://img.shields.io/badge/Java-17+-orange?style=flat-square&logo=openjdk)
![Oracle SQL](https://img.shields.io/badge/Oracle-SQL-red?style=flat-square&logo=oracle)
![JDBC](https://img.shields.io/badge/Conectivitate-JDBC-blue?style=flat-square)
![POO II](https://img.shields.io/badge/Disciplina-POO%20II%202026-green?style=flat-square)

> Aplicație Java cu interfață CLI pentru administrarea completă a unui cabinet stomatologic — personal medical, programări, consultații, tratamente și materiale dentare. Datele sunt stocate într-o bază de date SQL Server, iar acțiunile sunt monitorizate printr-un sistem de audit CSV asincron.

---

## 🏗️ Arhitectura Proiectului

Proiectul respectă principiul separării responsabilităților (*Separation of Concerns*), organizat în patru pachete principale:

| Pachet | Rol |
|--------|-----|
| `model` | Entitățile sistemului — încapsulare, moștenire și constante (Enum) |
| `repository` | Persistența datelor — interogări JDBC prin servicii generice |
| `service` | `CabinetService` și `AuditService` — logica aplicației și managementul fluxurilor |
| `main` | Punctul de intrare — interfața CLI cu navigare interactivă în submeniuri |

---

## 📐 Ierarhia Claselor

```
Persoana (abstractă)
├── Medic          —> specializare medicala (Enum)
├── Pacient        —> date de contact (telefon, CNP)
├── Asistent       —> personal suport
└── Tehnician      —> colaborator laborator

Entități independente:
├── Programare        —> coreleaza Pacient + Medic + Asistent + data
├── Consultatie       —> detalii vizita si diagnostic
├── Radiografie       —> investigatie imagistica legata de consultatie
├── Tratament         —> proceduri, costuri, durata
├── Proteze           —> legatura tehnician ↔ consultatie
├── MaterialDentar    —> resurse utilizate in cabinet
└── UtilizareMaterial —> coreleaza materialele cu tratamentele
```

```mermaid
graph LR
    A[Persoana\nabstractă] --> B[Medic]
    A --> C[Pacient]
    A --> E[Asistent]
    A --> F[Tehnician]
    B --> D{Specializare\nEnum}
    G[Programare] --> B
    G --> C
    G --> E
    H[Consultatie] --> G
    I[Radiografie] --> H
    J[Tratament] --> H
    K[Proteze] --> F
    K --> H
    L[UtilizareMaterial] --> J
    L --> M[MaterialDentar]
```

---

## 🚀 Acțiuni CLI

Aplicația rulează într-o buclă continuă cu navigare în submeniuri. Orice acțiune poate fi anulată prin introducerea opțiunii `0` pentru revenire.

### 👥 1. Gestiune Pacienți

| # | Acțiune | Detalii |
|---|---------|---------|
| 1.1 | Adăugare Pacient | Salvare în BD cu CNP unic (13 cifre), nume, prenume, telefon |
| 1.2 | Afișare toți pacienții | Preluarea listei complete din Oracle SQL |
| 1.3 | Editare nr. telefon | Operație `UPDATE` prin JDBC după CNP |
| 1.4 | Căutare după CNP | Identificare și afișare exactă |
| 1.5 | Istoric Medical Pacient | Fișa corelată cu toate investigațiile pacientului |

### 🩺 2. Gestiune Personal Medical

| # | Acțiune | Detalii |
|---|---------|---------|
| 2.1 | Adăugare Medic | CNP, nume, prenume + selectare specializare din Enum |
| 2.2 | Adăugare Asistent | CNP, nume, prenume |
| 2.3 | Căutare Medic după Specializare | Filtrare dinamică din baza de date |

### 📅 3. Programări, Consultații & Radiografii

| # | Acțiune | Detalii |
|---|---------|---------|
| 3.1 | Creare Programare | Corelare Pacient + Medic + Asistent după nume; status `confirmat` |
| 3.2 | Afișare Programări | Listă extrasă din baza de date |
| 3.3 | Anulare Programare | Operație `DELETE` după pacient |
| 3.4 | Adăugare Radiografie | Cod, dată efectuare, cod consultație asociată |
| 3.5 | Afișare toate Radiografiile | Listă completă din BD |
| 3.6 | Adăugare Consultație | Cod, dată, diagnostic, CNP medic, tip (inițială/ulterioară) |
| 3.7 | Afișare toate Consultațiile | Listă completă din BD |

### 💼 4. Tratamente, Proteze & Materiale

| # | Acțiune | Detalii |
|---|---------|---------|
| 4.1 | Înregistrare Tratament | Cod, consultație, status, tip, cost, durată |
| 4.2 | Afișare toate Tratamentele | Listă completă din BD |
| 4.3 | Adăugare Proteză | Tip proteză + CNP tehnician + cod consultație |
| 4.4 | Afișare toate Protezele | Listă completă din BD |
| 4.5 | Utilizare Material | Cod material + cod tratament + cantitate consumată |
| 4.6 | Afișare toate Utilizările | Monitorizarea stocurilor consumate per tratament |

---

## 🛠️ Specificații Tehnice

- **Limbaj:** Java 17+
- **Bază de date:** Oracle SQL RDBMS
- **Conectivitate:** JDBC (Java Database Connectivity)

### Arhitectură Singleton — Generic Repository

| Componentă | Descriere |
|------------|-----------|
| `DatabaseConfiguration` | Singleton — gestionează o singură conexiune activă la baza de date |
| `GenericRepository` | Execută orice query `executeUpdate` (CUD) sau `executeQuery` (Read) cu mapare automată |

### Sistem de Audit CSV

Clasa `AuditService` (Singleton) interceptează fiecare acțiune din CLI și o scrie **asincron** în `audit.csv`:

```
nume_actiune, timestamp
meniu_principal_optiunea_1, 2026-05-15T10:32:44
meniu_principal_optiunea_3, 2026-05-15T10:45:01
```

### Principii POO aplicate

- ✅ Moștenire și clase abstracte (`Persoana`)
- ✅ Încapsulare (atribute `private` + getteri/setteri)
- ✅ Polimorfism
- ✅ Singleton Pattern (`DatabaseConfiguration`, `AuditService`)
- ✅ Generic Repository Pattern

---

## 📁 Structura Proiectului

```
src/
├── config/
│   └── DatabaseConfiguration.java      # Singleton conexiune BD
├── model/
│   ├── Persoana.java                    # Clasa abstracta
│   ├── Medic.java
│   ├── Pacient.java
│   ├── Asistent.java
│   ├── Tehnician.java
│   ├── Specializare.java                # Enum specializari medicale
│   ├── Programare.java
│   ├── Consultatie.java
│   ├── Radiografie.java
│   ├── Tratament.java
│   ├── Proteze.java
│   ├── MaterialDentar.java
│   └── UtilizareMaterial.java
├── repository/
│   ├── GenericRepository.java           # Repository generic JDBC
│   ├── PacientRepository.java
│   ├── MedicRepository.java
│   ├── ConsultatieRepository.java
│   └── ProgramareRepository.java
├── service/
│   ├── CabinetService.java              # Logica principala
│   └── AuditService.java               # Singleton audit asincron
└── main/
    └── Main.java                        # Punct de intrare + CLI
audit.csv
```

---

## ⚙️ Configurare

### Cerințe

- Java 17+
- Oracle Database (local sau remote)
- Driver JDBC Oracle (`ojdbc11.jar`)

### 1. Configurare conexiune BD

Editează `DatabaseConfiguration.java` cu datele tale:

```java
private static final String URL = "jdbc:oracle:thin:@localhost:1521:XE";
private static final String USER = "utilizator_tau";
private static final String PASSWORD = "parola_ta";
```
### 2. Creare tabele BD

Rulează scriptul inclus în repository înainte de prima pornire a aplicației:

```sql
@schema.sql
```

Ordinea de creare contează din cauza FK-urilor:
`ASISTENT` → `PACIENT` → `MEDIC` → `TEHNICIAN` → `MATERIAL_DENTAR` → `PROGRAMARE` → `CONSULTATIE` → `RADIOGRAFIE` → `TRATAMENT` → `PROTEZE` → `UTILIZARE_MATERIAL`

### Schema bazei de date

![Diagrama conceptuala](Diagrama_conceptuala.png)

---
