import pkg.Interation as rel

rel.config_path = "pkg/tipos.config"
rel.bib_path = "bib/"
rel.db_path = "db/"


def main():
    config_path = "tipos.config"

    config = rel.ImportConfig()
    data = rel.ImportarData()
    rel.Interface(data, config)
    rel.Exportar2Bib(data)
    rel.Exportar2Db(data)


main()
