package model;

public class Tratament {
    private int codTratament;
    private int codConsultatie;
    private String status;
    private String tip;
    private double cost;
    private int durata;

    public Tratament(int codTratament, int codConsultatie, String status, String tip, double cost, int durata) {
        this.codTratament = codTratament;
        this.codConsultatie = codConsultatie;
        this.status = status;
        this.tip = tip;
        this.cost = cost;
        this.durata = durata;
    }

    public int getCodTratament() { return codTratament; }
    public String getStatus() { return status; }
    public String getTip() { return tip; }
    public double getCost() { return cost; }
    public int getDurata() { return durata; }

    public void setCodTratament(int codTratament) {
        this.codTratament = codTratament;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public void setTip(String tip) {
        this.tip = tip;
    }

    public void setCost(double cost) {
        this.cost = cost;
    }

    public void setDurata(int durata) {
        this.durata = durata;
    }

    public int getCodConsultatie() {
        return codConsultatie;
    }

    public void setCodConsultatie(int codConsultatie) {
        this.codConsultatie = codConsultatie;
    }

    @Override
    public String toString() {
        return "Tratament - Cod: " + codTratament + " | Cod Consultatie: " + codConsultatie +
                " | Status: " + status + " | Tip: " + tip + " | Cost: " + cost + " | Durata: " + durata;
    }
}