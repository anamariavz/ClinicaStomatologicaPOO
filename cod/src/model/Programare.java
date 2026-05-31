package model;

public class Programare {
    private String data;
    private String ora;
    private String status;

    private Pacient pacient;
    private Medic medic;
    private Asistent asistent;

    public Programare(String data, String ora, Asistent asistent, Medic medic, Pacient pacient, String status) {
        this.data = data;
        this.ora = ora;
        this.asistent = asistent;
        this.medic = medic;
        this.pacient = pacient;
        this.status = status;
    }

    public Programare() {

    }

    public String getData() {
        return data;
    }

    public void setData(String data) {
        this.data = data;
    }

    public Pacient getPacient() {
        return pacient;
    }

    public void setPacient(Pacient pacient) {
        this.pacient = pacient;
    }

    public Medic getMedic() {
        return medic;
    }

    public void setMedic(Medic medic) {
        this.medic = medic;
    }

    public Asistent getAsistent() {
        return asistent;
    }

    public void setAsistent(Asistent asistent) {
        this.asistent = asistent;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public String getOra() {
        return ora;
    }

    public void setOra(String ora) {
        this.ora = ora;
    }


    @Override
    public String toString() {
        return "Data: " + data + " | Pacient: " + pacient.getNume()
                + " | Medic: " + medic.getNume()
                + " | Status: " + status;
    }


}
