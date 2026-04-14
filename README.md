# 🦷 Clinică Stomatologică — Sistem de Gestiune

> Aplicație Java pentru gestionarea activității interne a unui cabinet stomatologic, dezvoltată în cadrul disciplinei **Programare Orientata pe Obiecte II (2026)**.

---

## 📋 Descriere Generală

Sistemul oferă o interfață de tip CLI (Command Line Interface) pentru administrarea completă a unui cabinet stomatologic: gestionarea personalului medical, programărilor, consultațiilor, tratamentelor și materialelor dentare.

---

## 🏗️ Arhitectura Proiectului

Proiectul respectă principiul separării responsabilităților (*Separation of Concerns*), organizat în trei pachete principale:

| Pachet | Rol |
|--------|-----|
| `model` | Entitățile sistemului — încapsulare, moștenire și constante (Enum) |
| `service` | Clasa `CabinetService` — logica aplicației |
| `main` | Punctul de intrare — interfața CLI |

---

## 📐 Ierarhia Claselor
```

Persoana (abstracta)
├── Medic          —> specializare medicala (Enum) 
├── Pacient        —> date de contact (telefon)
├── Asistent       —> personal suport
└── Tehnician      —> colaborator laborator

Entitati independente:
├── Programare     —> coreleaza Pacient + Medic + Asistent + data
├── Consultatie    —> detalii vizita si diagnostic
├── Tratament      —> proceduri, costuri, durata
└── MaterialDentar —> resurse utilizate in cabinet
```
---

## 🚀 Acțiuni disponibile în CLI
1.  ***Adăugare Pacient*** &rarr; Cu validare pentru formatul CNP-ului (13 cifre).
---
2.  ***Adăugare Medic*** &rarr; Selectarea specializării dintr-un submeniu bazat pe Enum.
---
3.  ***Adăugare Asistent*** &rarr; Înregistrarea personalului auxiliar.
---
4.  ***Creare Programare*** &rarr; Corelarea obiectelor și validarea disponibilității medicului.
---
5.  ***Afișare Programări*** &rarr; Listă sortată cronologic (utilizând `TreeSet`).
---
6.  ***Căutare Medic după Specializare*** &rarr; Filtrare bazată pe categoria medicală.
---
7.  ***Editare nr. telefon pacient*** &rarr; Demonstrează modificarea atributelor `private`.
---
8.  ***Căutare Pacient după CNP*** &rarr; Identificare unică în baza de date locală.
---
9.  ***Anulare Programare*** &rarr; Eliminarea unei intrări din colecție.
---
10. ***Afisare toți pacienții*** &rarr; Vizualizarea listei complete din `ArrayList`
---
```mermaid
graph LR
    A[Persoana] --> B[Medic]
    A --> C[Pacient]
    A --> E[Asistent]
    A --> F[Tehnician]
    B --> D{Specializare Enum}
    
    style A fill:#f9f,stroke:#333,stroke-width:2px
    style D fill:#bbf,stroke:#333,stroke-width:2px
```

## 🛠️ Specificații Tehnice

- **Limbaj:** Java 17+
- **Colecții utilizate:**
  - `ArrayList` — stocare dinamică a entităților
  - `TreeSet` — ordonare automată cronologică a programărilor
- **Principii POO aplicate:**
  - Moștenire și clase abstracte (`Persoana`)
  - Încapsulare (atribute `private` + getteri/setteri)
  - Polimorfism

---

## 📁 Structura Proiectului

```
src/
├── model/
│   ├── Persoana.java
│   ├── Medic.java
│   ├── Pacient.java
│   ├── Asistent.java
│   ├── Specializare.java
│   ├── Tehnician.java
│   ├── Programare.java
│   ├── Consultatie.java
│   ├── Tratament.java
│   └── MaterialDentar.java
├── service/
│   └── CabinetService.java
└── main/
└── Main.java

```

---