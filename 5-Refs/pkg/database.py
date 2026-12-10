import pkg.refs as fx
from dataclasses import dataclass

RefFields = list[str]
Config = dict[str, list[RefFields]]

def importbibconfig(file: str) -> Config:
    config: Config = dict()
    with open(file, "r", encoding="utf-8") as conf:
        for linha in conf:
            t, data = line2bibconfig(linha)
            config[t] = data
    return config


def line2bibconfig(linha: str, config: dict) -> tuple[str, list[RefFields]] :
    pass

# import data

def db2data(db: str) -> fx.Referencias:
    data = fx.Referencias()
    try:
        with open(db, "r", encoding="utf-8") as arquivo:
            for linha in arquivo:
                data.insert(*line2ref(linha))
    except FileNotFoundError:
        print("File not found")
    except Exception as e:
        print(e)
    return data


def line2ref(linha: str) -> tuple[str, str, fx.Ref]:
    pass

# Escrita

def data2db(data: fx.Referencias, destino: str):
    with open(destino, "w", encoding="utf-8") as arquivo:
        for tipo, listofrefs in data.items():
            for ref, campos in listofrefs.items():
                ref2db(ref, campos, tipo, arquivo)


def ref2db(ref, campos, tipo, arquivo):
    for field, value in campos.items():
        arquivo.write(f"{field}={value}--+--")
    arquivo.write(f"{ref}--+--{tipo}\n")


def data2bib(data: dict, destino: str):
    with open(destino, "w", encoding="utf-8") as arquivo:
        for tipo, listofrefs in data.items():
            arquivo.write(f"%{tipo}\n")
            for ref, campos in listofrefs.items():
                ref2bib(ref, campos, tipo, arquivo)
                arquivo.write("\n")
            arquivo.write("\n")


def ref2bib(ref: str, campos: dict[str, str], tipo: str, arquivo):
    arquivo.write(f"@{tipo}{{{ref}")
    for field, value in campos.items():
        arquivo.write(f",\n\t{field} = {{{value}}}")
    arquivo.write("\n}\n\n")
