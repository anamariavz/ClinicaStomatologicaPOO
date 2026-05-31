package model;

public enum Specializare {
    STOMATOLOGIE_GENERALA("Stomatologie Generala"),
    ORTODONTIE("Ortodonție"),
    ENDODONTIE("Endodonție"),
    PARODONTOLOGIE("Parodontologie"),
    CHIRURGIE("Chirurgie"),
    PEDODONTIE("Pedodonție");

    private final String nume;

    Specializare(String nume) {
        this.nume = nume;
    }

    public String getNume() {
        return nume;
    }
}