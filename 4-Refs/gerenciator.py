import pkg.Interation as rel




def main():
    config_path = "config.txt"
    bib_path = "bib/"
    db_path = "db/"

    config = rel.ImportConfig(config_path)
    data, file = rel.ImportarData(db_path)
    rel.Interface(data, config)
    rel.Exportar2Bib(data,bib_path, file)
    rel.Exportar2Db(data, db_path, file)


main()
