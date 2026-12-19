class_name QuadroDeFotosDoAdega
extends RefCounted

## Fatia 3476: Quadro de fotos, o quadro de fotos na adega exponha a familia da roda e guarda a saudade.

const PRECO_FOTOS := 9139
const GORJETA_FOTOS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FOTOS)
	comprada = true

static func gorjeta_fotos() -> int:
	return GORJETA_FOTOS if comprada else 0
