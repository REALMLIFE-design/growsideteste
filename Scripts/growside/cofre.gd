extends RefCounted
class_name CofreDoPonto

## O Cofre do Ponto: a poupanca da quebrada. Grana guardada no cofre
## nao tem dono declarado — a policia apreende carteira, cofre fica.
## A contrapartida e vida real: cofre tem teto, e grana parada nao
## fecha negocio nenhum.

const TETO := 2000

static var valor := 0

static func guardar(quanto: int) -> int:
	var espaco := TETO - valor
	var aceito: int = mini(quanto, espaco)
	if aceito <= 0:
		return 0
	if not Grana.gastar(aceito):
		return 0
	valor += aceito
	return aceito

static func sacar(quanto: int) -> int:
	var saida: int = mini(quanto, valor)
	if saida <= 0:
		return 0
	valor -= saida
	Grana.adicionar(saida)
	return saida
