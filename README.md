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

| Cod | Acțiune | Detalii / Funcționalitate din Cod |
| :--- | :--- | :--- |
| **1.1** | Adăugare Pacient | Salvare în BD cu CNP unic (13 cifre), nume, prenume, telefon. |
| **1.2** | Afișare toți pacienții | Preluarea listei complete din Oracle SQL și afișarea în consolă. |
| **1.3** | Editare nr. telefon | Validare existență pacient după CNP $\rightarrow$ Operație `UPDATE` prin JDBC. |
| **1.4** | Căutare după CNP | Identificare rapidă și afișare text a datelor unui singur pacient. |
| **1.5** | Istoric Medical Pacient | Afișează fișa corelată cu toate investigațiile și tratamentele pacientului. |
| **1.6** | Ștergere Pacient | **Ștergere în cascadă:** Elimină programările pacientului din DB/RAM, apoi pacientul. |

### 🩺 2. Gestiune Personal Medical

| Cod | Acțiune | Detalii / Funcționalitate din Cod |
| :--- | :--- | :--- |
| **2.1** | Adăugare Medic | Verifică unicitate CNP + introducere nume/prenume + selectare specializare din `Enum`. |
| **2.2** | Adăugare Asistent | Verifică unicitate CNP + introducere nume și prenume. |
| **2.3** | Căutare Medic după Specializare | Filtrare dinamică în baza de date pe baza selecției din lista de specializări. |
| **2.4** | Ștergere Medic | Elimină medicul selectat după CNP din baza de date, alături de legăturile aferente. |

### 📅 3. Programări, Consultații & Radiografii

| Cod | Acțiune | Detalii / Funcționalitate din Cod |
| :--- | :--- | :--- |
| **3.1** | Creare Programare | Preluare obiecte după Nume $\rightarrow$ Validare suprapunere orară (RAM) $\rightarrow$ Inserare în Oracle (`confirmat`). |
| **3.2** | Afișare Programări | Listă extrasă direct din baza de date (cu maparea corectă a CNP-urilor). |
| **3.3** | Anulare Programare | Căutare după nume $\rightarrow$ Afișare listă numerotată $\rightarrow$ `DELETE` nativ în Oracle + curățare cache. |
| **3.4** | Adăugare Radiografie | Înregistrare cod radiografie, dată efectuare și legarea ei de un cod de consultație. |
| **3.5** | Afișare toate Radiografiile | Afișează lista completă a radiografiilor salvate în baza de date. |
| **3.6** | Adăugare Consultație | **Validare:** Se permite doar dacă medicul are deja o programare în acea zi $\rightarrow$ Inserare în DB. |
| **3.7** | Afișare toate Consultațiile | Afișează istoricul complet al consultațiilor din cabinet. |

### 💼 4. Tratamente, Proteze & Materiale

| Cod | Acțiune | Detalii / Funcționalitate din Cod |
| :--- | :--- | :--- |
| **4.1** | Înregistrare Tratament | **Validare:** Caută consultația după ID. Dacă există, adaugă tratamentul (cost, durată, tip, status). |
| **4.2** | Afișare toate Tratamentele | Listă completă din BD cu toate detaliile intervențiilor efectuate. |
| **4.3** | Adăugare Proteză | Înregistrare tip proteză, CNP tehnician responsabil și asocierea cu codul consultației. |
| **4.4** | Afișare toate Protezele | Listă completă din BD pentru monitorizarea lucrărilor protetice. |
| **4.5** | Utilizare Material | Înregistrare consum: corelează un cod de material cu un cod de tratament și cantitatea folosită. |
| **4.6** | Afișare toate Utilizările | Monitorizarea stocurilor consumate efectiv per tratament stomatologic. |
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

- Moștenire și clase abstracte (`Persoana`)
- Încapsulare (atribute `private` + getteri/setteri)
- Polimorfism
- Singleton Pattern (`DatabaseConfiguration`, `AuditService`)
- Generic Repository Pattern

---

## 📁 Structura Proiectului

```
src/
├── config/
│   └── DatabaseConfiguration.java      # Singleton conexiune BD
├── main/
│   ├── Main.java 
│   └── InputValidator.java 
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
│   ├── AsistentRepository.java
│   ├── MedicRepository.java
│   ├── ConsultatieRepository.java
│   ├── ProtezaRepository.java
│   ├── RadiografieRepository.java
│   ├── TratamentRepository.java
│   ├── UtilizareMaterialRepository.java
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
