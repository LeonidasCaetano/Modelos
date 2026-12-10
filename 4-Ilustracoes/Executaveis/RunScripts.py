from pathlib import Path
import runpy
import sys


def get_option() -> Path | None:
    print("Pastas disponíveis:")
    pastas = sorted(
        p for p in Path(".").iterdir()
        if p.is_dir() and not p.name.startswith((".", "_"))
    )
    for p in pastas:
        print(f"\t{p.name}")
    escolha = input("Pasta escolhida: ").strip()
    return Path(escolha) if escolha else None


def list_exec(pasta: Path) -> list[Path]:
    return sorted(
        arq for arq in pasta.glob("*.py")
        if not arq.name.startswith("__")
    )


def showscripts(executaveis: list[Path]) -> None:
    print("Executáveis na pasta:")
    for script in executaveis:
        print(f"\t- {script.name}")


def get_ridof_opt() -> str:
    print("Opções:")
    print("\tall")
    print("\tpart <prefixo>")
    print("\tarq <nome_do_arquivo>")
    return input("Opção: ").strip()


def get_ridof(opt: str, executaveis: list[Path]) -> list[Path]:
    partes = opt.split(maxsplit=1)
    comando = partes[0]
    argumento = partes[1].strip() if len(partes) > 1 else ""

    match comando:
        case "all":
            return executaveis
        case "part" if argumento:
            return [arq for arq in executaveis if arq.name.startswith(argumento)]
        case "arq" if argumento:
            return [
                arq for arq in executaveis
                if arq.name == argumento or arq.stem == argumento
            ]
        case _:
            return []


def get_scripts(executaveis: list[Path]) -> list[Path]:
    rid_opt = get_ridof_opt()
    if not rid_opt:
        return []
    return get_ridof(rid_opt, executaveis)


def dofile(arquivo: Path) -> bool:
    pasta_script = str(arquivo.parent.resolve())
    sys.path.insert(0, pasta_script)
    try:
        runpy.run_path(str(arquivo), run_name="__main__")
        return True
    except Exception as e:
        print(f"Error when executing {arquivo}:\n {e}")
        return False
    finally:
        if pasta_script in sys.path:
            sys.path.remove(pasta_script)


def main():
    pasta = get_option()
    if not pasta or not pasta.is_dir():
        print("Pasta inválida ou inexistente.")
        return

    executaveis = list_exec(pasta)
    if not executaveis:
        print("Nenhum script encontrado na pasta.")
        return

    showscripts(executaveis)
    selecionados = get_scripts(executaveis)
    if not selecionados:
        print("Nenhum script selecionado.")
        return

    resultados = [(script, dofile(script)) for script in selecionados]
    for script, sucesso in resultados:
        print(f"{script.name}: {'Sucesso' if sucesso else 'Erro'}")


main()
