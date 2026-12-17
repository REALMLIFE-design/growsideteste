class_name PalheiroDePrataDoChefao
extends RefCounted

const PRECO_PALHEIRO_DE_PRATA := 2329
const GORJETA_PALHEIRO_DE_PRATA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PALHEIRO_DE_PRATA)
	comprada = true

static func gorjeta_palheiro_de_prata() -> int:
	return GORJETA_PALHEIRO_DE_PRATA if comprada else 0
