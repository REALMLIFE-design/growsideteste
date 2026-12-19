class_name ArrastaoDeRedesDaEsquina
extends RefCounted

## Fatia 3860: Arrastao de Redes da Esquina, O arrastao de redes da esquina guardava as redes da banca..

const PRECO_REDES := 9523
const GORJETA_REDES := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_REDES)
	comprada = true

static func gorjeta_redes() -> int:
	return GORJETA_REDES if comprada else 0
