package model;

public class Medic extends Persoana{
    private Specializare specializare;

    public Medic(String cnp, String nume, String prenume, Specializare specializare) {
        super(cnp, nume, prenume);
        this.specializare = specializare;
    }

    public Specializare getSpecializare() {
        return specializare;
    }

    public void setSpecializare(Specializare specializare) {
        this.specializare = specializare;
    }
}
