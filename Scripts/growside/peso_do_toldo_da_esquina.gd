class_name PesoDoToldoDaEsquina
extends RefCounted

## Fatia 3104: o peso do toldo da esquina de lata cheia de cimento segurou a lona no vento da tarde e a visita que conferiu o peso do toldo salvou a banca da chuva que veio e cada visita rendia prata

const PRECO_PESOTOLDO := 8161
const GORJETA_PESOTOLDO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PESOTOLDO)
	comprada = true

static func gorjeta_pesotoldo() -> int:
	return GORJETA_PESOTOLDO if comprada else 0
