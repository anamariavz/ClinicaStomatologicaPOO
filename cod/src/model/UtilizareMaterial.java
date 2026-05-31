package model;

public class UtilizareMaterial {
    private int codMaterial;
    private int codTratament;
    private String cantitate;

    public UtilizareMaterial(int codMaterial, int codTratament, String cantitate) {
        this.codMaterial = codMaterial;
        this.codTratament = codTratament;
        this.cantitate = cantitate;
    }

    public int getCodMaterial() {
        return codMaterial;
    }

    public void setCodMaterial(int codMaterial) {
        this.codMaterial = codMaterial;
    }

    public int getCodTratament() {
        return codTratament;
    }

    public void setCodTratament(int codTratament) {
        this.codTratament = codTratament;
    }

    public String getCantitate() {
        return cantitate;
    }

    public void setCantitate(String cantitate) {
        this.cantitate = cantitate;
    }

    @Override
    public String toString() {
        return "Utilizare - Cod Material: " + codMaterial + " | Cod Tratament: " + codTratament + " | Cantitate utilizata: " + cantitate;
    }
}
