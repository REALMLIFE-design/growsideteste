extends RefCounted
class_name CortinaDoBar

## Fatia 314: a cortininha xadrez que o Pixote pendura na janela do
## bar, comprada no celular por R$230: cada óleo vendido no balcão
## rende a gorjeta da freguesia pelo clima da cortina.

const PRECO_CORTINA := 230
const GORJETA_POR_OLEO := 6

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CORTINA):
		return false
	comprada = true
	return true

static func gorjeta_freguesia() -> int:
	if comprada:
		return GORJETA_POR_OLEO
	return 0
