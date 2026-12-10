import pkg.refs as fx

RefFields = list[str]
Config = dict[str, list[RefFields]]


def importbibconfig(file: str) -> Config:
    config: Config = dict()
    with open(file, "r", encoding="utf-8") as conf:
        for linha in conf:
            t, data = line2bibconfig(linha)
            config[t] = data
    return config


def line2bibconfig(linha: str, config: dict) -> tuple[str, list[RefFields]]:
    tipo, *fieldss = linha.strip().split("--part--")
    fields : list[RefFields] = []
    for group_field in fieldss:
        fields.append(group_field.strip().split(" "))
    return tipo, fields



def db2data(db: str) -> fx.Referencias:
    data = fx.Referencias()
    with open(db, "rb", encoding="utf-8") as arquivo:
        for linha in arquivo:
            data.insert(*line2ref(linha))
    return data


def line2ref(linha: str) -> tuple[str, str, fx.Ref]:
    key, tipo, *reff = linha.strip().split("--+--")
    ref : fx.Ref = {}
    for field in reff:
        k, v = field.split("=")
        ref[k] = v
    return (key, tipo, ref)



def data2db(data: fx.Referencias, destino: str) -> None:
    tabela = data.referencias.group_by_type()

    with open(destino, "wb", encoding="utf-8") as arquivo:
        for t, R  in tabela.items():
            for k, r in R.items():
                ref2db(k, t, r, arquivo)


def ref2db(key: str, tipo: str, campos: fx.Ref, arquivo) -> None:
    arquivo.write(f"{key}--+--{tipo}")
    for field, value in campos.items():
        arquivo.write(f"--+--{field}={value}")
    arquivo.write("\n")



def data2bib(data: fx.Referencias, destino: str):
    tabela = data.referencias.group_by_type()

    with open(destino, "w", encoding="utf-8") as arquivo:
        for t, R in tabela.items():
            arquivo.write(f"%{t}\n")
            for k, r in R.items():
                ref2bib(k, t, r, arquivo)
                arquivo.write("\n")
            arquivo.write("\n")


def ref2bib(key: str, tipo: str, campos: fx.Ref, arquivo):
    arquivo.write(f"@{tipo}{{{key}")
    for field, value in campos.items():
        arquivo.write(f",\n\t{field} = {{{value}}}")
    arquivo.write("\n}\n\n")
