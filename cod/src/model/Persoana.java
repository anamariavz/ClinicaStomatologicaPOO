package model;

public abstract class Persoana {
    private String cnp;
    private String nume;
    private String prenume;

    public Persoana(String cnp, String nume, String prenume) {
        this.cnp = cnp;
        this.nume = nume;
        this.prenume = prenume;
    }

    public String getCnp() {
        return cnp;
    }

    public String getNume() {
        return nume;
    }

    public String getPrenume() {
        return prenume;
    }

    public void setCnp(String cnp) {
        if (cnp != null && cnp.matches("\\d{13}")) { // Regex pentru fix 13 cifre
            this.cnp = cnp;
        } else {
            throw new IllegalArgumentException("CNP invalid! Trebuie sa aiba 13 cifre.");
        }
    }

    public void setNume(String nume) {
        this.nume = nume;
    }

    public void setPrenume(String prenume) {
        this.prenume = prenume;
    }

    @Override
    public String toString() {
        return "Nume: " + nume + " " + prenume + " (CNP: " + cnp + ")";
    }
}
