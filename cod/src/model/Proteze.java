package model;

public class Proteze {
    private String tipProteza;
    private String cnpTehnician;
    private int codConsultatie;

    public Proteze(String tipProteza, String cnpTehnician, int codConsultatie) {
        this.tipProteza = tipProteza;
        this.cnpTehnician = cnpTehnician;
        this.codConsultatie = codConsultatie;
    }

    public String getTipProteza() { return tipProteza; }
    public void setTipProteza(String tipProteza) { this.tipProteza = tipProteza; }

    public String getCnpTehnician() { return cnpTehnician; }
    public void setCnpTehnician(String cnpTehnician) { this.cnpTehnician = cnpTehnician; }

    public int getCodConsultatie() { return codConsultatie; }
    public void setCodConsultatie(int codConsultatie) { this.codConsultatie = codConsultatie; }

    @Override
    public String toString() {
        return "Proteza Tip: " + tipProteza + " | CNP Tehnician: " + cnpTehnician + " | Cod Consultatie: " + codConsultatie;
    }
}