class_name TampaDaGamelaDaEsquina
extends RefCounted

## Fatia 2859: a tampa da gamela da esquina de tabuinha de cedro cobria a fruta do balcao do sol da tarde e a visita que levantava a tampa da gamela escolhia a fruta do fundo madura e cada visita rendia prata

const PRECO_TAMPAGAMELA := 7426
const GORJETA_TAMPAGAMELA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TAMPAGAMELA)
	comprada = true

static func gorjeta_tampagamela() -> int:
	return GORJETA_TAMPAGAMELA if comprada else 0
