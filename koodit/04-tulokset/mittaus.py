import csv


def lue_mittaukset(polku):
    """Lukee mittaustulokset CSV-tiedostosta listaksi liukulukuja."""
    with open(polku, encoding="utf-8") as tiedosto:
        return [float(rivi["arvo"]) for rivi in csv.DictReader(tiedosto)]


if __name__ == "__main__":
    arvot = lue_mittaukset("mittaukset.csv")
    print(f"{len(arvot)} mittausta, suurin {max(arvot):.2f}")
