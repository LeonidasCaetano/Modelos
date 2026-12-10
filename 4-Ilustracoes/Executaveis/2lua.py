import json
import sys
import pandas as pd


def obter_argumentos():
    plania = "../Planilhas/" + (sys.argv[1] if len(sys.argv) > 1 else input("Insira o nome da planilha: "))
    pagina = sys.argv[2] if len(sys.argv) > 2 else input("Insira o nome da página: ")
    dest = "../DumbVars/" + (sys.argv[3] if len(sys.argv) > 3 else input("Insira o arquivo de destino: "))
    return plania, pagina, dest


def formatar_valor_lua(val):
    if isinstance(val, bool):
        return "true" if val else "false"
    if isinstance(val, (int, float)):
        return str(int(val)) if isinstance(val, float) and val.is_integer() else str(val)
    return json.dumps(str(val), ensure_ascii=False)


def gerar_codigo_lua(planilha):
    tabelas_criadas = set()
    linhas_lua = []

    for linha in planilha.itertuples(index=False):
        celulas = [c for c in linha if pd.notna(c)]
        if len(celulas) < 2:
            continue

        chaves = [str(c).strip() for c in celulas[:-1]]
        valor = formatar_valor_lua(celulas[-1])

        for i in range(1, len(chaves)):
            prefixo = ".".join(chaves[:i])
            if prefixo not in tabelas_criadas:
                linhas_lua.append(f"{prefixo} = {prefixo} or {{}}")
                tabelas_criadas.add(prefixo)

        linhas_lua.append(f"{'.'.join(chaves)} = {valor}")

    return "\n".join(linhas_lua) + ("\n" if linhas_lua else "")


def salvar_arquivo(dest, conteudo):
    with open(dest, "w", encoding="utf-8") as f:
        f.write(conteudo)


def main():
    plania, pagina, dest = obter_argumentos()
    try:
        planilha = pd.read_excel(plania, sheet_name=pagina, header=None)
        saida = gerar_codigo_lua(planilha)
        salvar_arquivo(dest, saida)
        print(saida, end="")
    except FileNotFoundError:
        print("Arquivo não encontrado. Verifique o caminho e o nome da planilha.")
    except PermissionError:
        print("Permissão negada. Feche a planilha se ela estiver aberta em outro programa.")
    except ValueError as e:
        print(f"Erro de valor ou aba inexistente: {e}")
    except Exception as e:
        print(f"Erro inesperado: {e}")


main()