class_name TampaDoFeijaoDoBar
extends RefCounted

## Fatia 3058: a tampa do feijao do bar de lata amassada cobria a tigela na pausa da rodada e a visita que ergueu a tampa do feijao achou a porção guardada quentinha e cada visita rendia prata

const PRECO_TAMPAFEIJAO := 8023
const GORJETA_TAMPAFEIJAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TAMPAFEIJAO)
	comprada = true

static func gorjeta_tampafeijao() -> int:
	return GORJETA_TAMPAFEIJAO if comprada else 0
