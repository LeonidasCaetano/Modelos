# Gerenciamento
from dataclasses import dataclass, field


class OperationalError(Exception):
    pass


Ref = dict[str, str]


@dataclass
class Table:
    tab: dict[str, tuple[str, Ref]] = field(default_factory=dict)

    def drop(self, key: str):
        return self.tab.pop(key, None) != None


    def group_by_type(self) -> dict[str, dict[str, Ref]]:
        grouped: dict[str, dict[str, Ref]] = {}
        for k, (t, r) in self.tab.items():
            if t not in grouped:
                grouped[t] = {}
            grouped[t][k] = r
        return grouped


@dataclass
class Referencias:
    referencias: Table = field(default_factory=Table)

    def insert(self, key: str, tipo: str, ref: Ref):
        if key in self.referencias.tab.keys() :
            raise OperationalError("Key already used")
        self.referencias.tab[key] = (tipo, ref)


    def remove(self, key: str) -> bool:
        return self.referencias.drop(key)

        
    def edit(self, key: str, list_of_change: dict[str, str]):
        if key not in self.referencias.tab.keys():
            raise OperationalError("Reference not defined")
        local_ref = self.referencias.tab[key][1]
        for field, value in list_of_change.items():
            local_ref[field] = value


    def view(self, key: str, ref: Ref, config_main: list[str]):
        print(f"\t{' ' * 4}>>{key}")
        for k in config_main:
                if k in ref:
                    print(f"\t\t{k}: {ref[k]}")


    def view_refs(self, config: dict[str, list[list[str]]], opt):
        grouped = self.referencias.group_by_type()
        match opt:
            case 'todos':
                for t, D in grouped.items():
                    print(f"\t>{t}:")
                    for k, r in D.items():
                        self.view(k, r, config[t][0])
            case _:
                print(f"\t>{opt}:")
                if opt not in grouped.keys():
                    return
                for k, r in grouped[opt].items():
                    self.view(k, r, config[opt][0])

