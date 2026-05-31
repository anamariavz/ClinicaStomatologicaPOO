package model;

public class Pacient extends Persoana{
    private String numarTelefon;

    public Pacient(String cnp, String nume, String prenume, String numarTelefon) {
        super(cnp, nume, prenume);
        this.numarTelefon = numarTelefon;
    }

    public String getNumarTelefon() {
        return numarTelefon;
    }
}
