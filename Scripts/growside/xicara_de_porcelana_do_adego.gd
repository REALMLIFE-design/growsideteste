class_name XicaraDePorcelanaDoAdego
extends RefCounted

## Fatia 2810: a xicara de porcelana do adego de flor azul era a xicara da visita ilustre e a visita que tomava o cafe na xicara de porcelana ouvia a historia da encomenda da serra e cada visita rendia prata

const PRECO_XICARA := 7279
const GORJETA_XICARA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_XICARA)
	comprada = true

static func gorjeta_xicara() -> int:
	return GORJETA_XICARA if comprada else 0
