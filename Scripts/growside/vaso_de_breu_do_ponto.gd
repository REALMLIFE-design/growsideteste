class_name VasoDeBreuDoPonto
extends RefCounted

## Fatia 2597: vaso de barro com breu guardando caneta no balcao do ponto

const PRECO_BREU := 6640
const GORJETA_BREU := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BREU)
	comprada = true

static func gorjeta_breu() -> int:
	return GORJETA_BREU if comprada else 0
