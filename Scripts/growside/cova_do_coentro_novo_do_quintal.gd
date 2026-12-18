class_name CovaDoCoentroNovoDoQuintal
extends RefCounted

## Fatia 3116: a cova do coentro novo do quintal espalhou o cheirinho forte na terra molhada da manha e a visita que colheu o coentro novo da cova temperou a feijoada do sábado e cada visita rendia prata

const PRECO_COVACOENTRONOVO := 8197
const GORJETA_COVACOENTRONOVO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVACOENTRONOVO)
	comprada = true

static func gorjeta_covacoentronovo() -> int:
	return GORJETA_COVACOENTRONOVO if comprada else 0
