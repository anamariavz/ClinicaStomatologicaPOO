package model;

public class Radiografie {
    private int codRadiografie;
    private String dataEfectuarii;
    private int codConsultatie;

    public Radiografie(int codRadiografie, String dataEfectuarii, int codConsultatie) {
        this.codRadiografie = codRadiografie;
        this.dataEfectuarii = dataEfectuarii;
        this.codConsultatie = codConsultatie;
    }

    public int getCodRadiografie() {
        return codRadiografie;
    }

    public void setCodRadiografie(int codRadiografie) {
        this.codRadiografie = codRadiografie;
    }

    public String getDataEfectuarii() {
        return dataEfectuarii;
    }

    public void setDataEfectuarii(String dataEfectuarii) {
        this.dataEfectuarii = dataEfectuarii;
    }

    public int getCodConsultatie() {
        return codConsultatie;
    }

    public void setCodConsultatie(int codConsultatie) {
        this.codConsultatie = codConsultatie;
    }

    @Override
    public String toString() {
        return "Cod Radiografie: " + codRadiografie + " | Data: " + dataEfectuarii + " | Cod Consultatie: " + codConsultatie;
    }
}
