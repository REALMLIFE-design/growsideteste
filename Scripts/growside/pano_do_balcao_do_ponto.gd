class_name PanoDoBalcaoDoPonto
extends RefCounted

## Fatia 3415: Pano do balcão, o pano úmido do balcão do ponto limpava o balcão e guardava o cheiro de café.

const PRECO_PANOBALCAO := 9078
const GORJETA_PANOBALCAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PANOBALCAO)
	comprada = true

static func gorjeta_panobalcao() -> int:
	return GORJETA_PANOBALCAO if comprada else 0
