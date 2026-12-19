class_name PandeiroDoPonto
extends RefCounted

## Fatia 2707: o pandeiro pendurado no ponto marcava o compasso da roda de samba e a visita que batucava junto ficava ate o fim do improviso e cada visita rendia prata

const PRECO_PANDEIRO := 6970
const GORJETA_PANDEIRO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PANDEIRO)
	comprada = true

static func gorjeta_pandeiro() -> int:
	return GORJETA_PANDEIRO if comprada else 0
