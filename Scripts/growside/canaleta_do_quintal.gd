class_name CanaletaDoQuintal
extends RefCounted

## Fatia 1666: a canaleta do quintal colhia a água da chuva do telhado pro balde da horta e a visita que via a canleta pingando sabia que a casa aproveitava tudo e cada visita rendia prata

const PRECO_canaleta := 3847
const GORJETA_canaleta := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_canaleta)
	comprada = true

static func gorjeta_canaleta() -> int:
	return GORJETA_canaleta if comprada else 0
