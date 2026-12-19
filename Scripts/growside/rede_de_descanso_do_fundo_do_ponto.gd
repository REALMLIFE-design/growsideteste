class_name RedeDeDescansoDoFundoDoPonto
extends RefCounted

## Fatia 1897: a rede de descanso do fundo do ponto estendia atrás da porta dos fundos pro cochilo do almoço e a visita que testava a rede de descanso do fundo do ponto só acordava depois da tarde e cada visita rendia prata

const PRECO_redefundo := 4540
const GORJETA_redefundo := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_redefundo)
	comprada = true

static func gorjeta_redefundo() -> int:
	return GORJETA_redefundo if comprada else 0
