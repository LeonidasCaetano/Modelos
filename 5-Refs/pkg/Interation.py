from prompt_toolkit import prompt
import pkg.refs as refs
import pkg.database as db

file = ""
bib_path = ""
db_path = ""

class InterationError(Exception):
    pass


# =============================================================================

def ImportConfig(config_path) -> db.Config:
    return db.importbibconfig(config_path)


def ImportarData() -> refs.Referencias:
    print("Insira o nome do arquivo em que estão as referencias(somente nome)")
    print("Caso não exista, insira o nome do que irá exportar")
    while True:
        newfile = input(f"Arquivo: ").strip()
        try:
            data = db.db2data(f"{db_path}{newfile}.refdb")
            global file; file = newfile
            break
        except FileNotFoundError:
            print(f"Erro em {f"{db_path}{newfile}.refdb"}: Arquivo não encontrado")
    return data


# =============================================================================


def get_option(
    part_config: list[db.RefFields],
    ref: refs.Ref = {}
) -> refs.Ref:

    cont: refs.Ref = dict()
    for campo in part_config[0]:
        cont[campo] = prompt(f"{campo}: ", default=ref.get(campo, "")).strip()
        
        
    for campos in part_config[1:]:
        opt = input("Deseja verificar campos opcionais? Y/n\n")
        if opt == "n":
            break
        for campo in campos:
            cont[campo] = prompt(f"{campo}: ", default=ref.get(campo, "")).strip()
    return cont


def InsertRef(data: refs.Referencias, config: db.Config) -> None:
    tipo = input("Insira o tipo da referencia: ")
    if tipo not in config.keys():
        raise InterationError("Tipo de referência não definido")
    chave = input("Insira a chave da referência: ")
    change = get_option(config[tipo], {})
    data.insert(chave, tipo, change)


def EditarRef(data: refs.Referencias, config: db.Config) -> None:
    chave = input("Insira a chave da referência: ")
    if chave not in data.referencias.tab.keys():
        raise InterationError("Referência não existe!")
    tipo = data.referencias.tab[chave][0]
    change = get_option(config[tipo], data.referencias.tab[chave][1])
    data.edit(chave, change)


def RemoverRef(data: refs.Referencias) -> None:
    chave = prompt("Insira a chave da referência: ")
    print("Removido com sucesso" if data.remove(chave) else "Chave inexistente")


def Visualizarref(data: refs.Referencias, config: db.Config) -> None:
    tipo = prompt(
        "Insira o tipo da referencia a ser visualizado: ", default="todos")
    data.view_refs(config, tipo)


# =============================================================================


def Exportar2Bib(data: refs.Referencias):
    dest_bib = f"{bib_path}{file}.bib"
    db.data2bib(data, dest_bib)


def Exportar2Db(data: refs.Referencias):
    dest_db = f"{db_path}{file}.refdb"
    db.data2db(data, dest_db)


# =============================================================================


def Get_entrada_opt():
    print("""
\t1 - Inserir Referência
\t2 - Editar Referência
\t3 - Remover Referência
\t4 - Visualizar
\t5 - Prosseguir""")
    return input("Opção: ")


def Interface(data: refs.Referencias, config: db.Config):
    counter = 0
    try:
        while True:
            counter+=1
            entrada = Get_entrada_opt()
            match entrada:
                case "1":
                    data = InsertRef(data, config)
                case "2":
                    data = EditarRef(data, config)
                case "3":
                    data = RemoverRef(data)
                case "4":
                    Visualizarref(data, config)
                case "5":
                    break
                case _:
                    print("Insira uma opção válida!")

            if counter > 100:
                print("Você deveria tomar um café e descansar")
                break
    except InterationError as e:
        print("Something went wrong")
        print(e)
    except Exception as e:
        print("Something went wrong")
        print(e)
