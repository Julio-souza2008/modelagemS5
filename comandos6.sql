-- database: ./db6.sqlite
CREATE TABLE Hospedes (
    HospedesID INT PRIMARY KEY,
    NomeHospede TEXT);

CREATE TABLE Quartos (
    QuartosID INT PRIMARY KEY,
    TipoQuarto TEXT,
    PrecoDiaria DECIMAL(10,2) CHECK(PrecoDiaria >=0));

CREATE TABLE Reservas(
    ReservaID INT PRIMARY KEY,
    Data DATE,
    HospedesID INT,
    QuartosID INT,
    DataCheckOut DATE,
    DataCheckIN DATE,
    FOREIGN KEY (QuartosID) REFERENCES Quartos (QuartosID)
    FOREIGN KEY (HospedesID) REFERENCES Hospedes (HospedesID))