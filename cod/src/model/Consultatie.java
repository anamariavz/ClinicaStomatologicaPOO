package model;

public class Consultatie {
    private int codConsultatie;
    private String data;
    private String diagnostic;
    private Medic medic;
    private String tipConsultatie;

    public Consultatie(int codConsultatie, String data, String diagnostic, Medic medic, String tipConsultatie) {
        this.codConsultatie = codConsultatie;
        this.data = data;
        this.diagnostic = diagnostic;
        this.medic = medic;
        this.tipConsultatie = tipConsultatie;
    }

    public String getData() {
        return data;
    }

    public void setData(String data) {
        this.data = data;
    }

    public String getDiagnostic() {
        return diagnostic;
    }

    public void setDiagnostic(String diagnostic) {
        this.diagnostic = diagnostic;
    }

    public Medic getMedic() {
        return medic;
    }

    public void setMedic(Medic medic) {
        this.medic = medic;
    }

    public String getTipConsultatie() {
        return tipConsultatie;
    }

    public void setTipConsultatie(String tipConsultatie) {
        this.tipConsultatie = tipConsultatie;
    }

    public int getCodConsultatie() {
        return codConsultatie;
    }

    public void setCodConsultatie(int codConsultatie) {
        this.codConsultatie = codConsultatie;
    }

    @Override
    public String toString() {
        return codConsultatie + " " + "Consultație [" + tipConsultatie + "] din data " + data +
                " | Medic: Dr. " + (medic != null ? medic.getNume() + " " + medic.getPrenume() : "N/A") +
                " | Diagnostic: " + diagnostic;
    }
}
