class_name LetreiroDePrecosDaEsquina
extends RefCounted

## Fatia 3855: Letreiro de Precos da Esquina, O letreiro de precos da esquina exibia as ofertas da banca..

const PRECO_LETREIRO_PRECOS := 9518
const GORJETA_LETREIRO_PRECOS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LETREIRO_PRECOS)
	comprada = true

static func gorjeta_letreiro_precos() -> int:
	return GORJETA_LETREIRO_PRECOS if comprada else 0
