class_name TabuletaDaEsquina
extends RefCounted

## Fatia 1984: a tabuleta da esquina balançava na porta do mercadinho com o anuncio da letra em giz e a turma que leu a tabuleta da esquina juntou o troco da merenda e cada visita rendia prata

const PRECO_TABULETA := 4801
const GORJETA_TABULETA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TABULETA)
	comprada = true

static func gorjeta_tabuleta() -> int:
	return GORJETA_TABULETA if comprada else 0
