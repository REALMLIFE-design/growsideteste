class_name CovaDaFramboesaDoQuintal
extends RefCounted

## Fatia 3236: framboesa do quintal que só dá na sombra do jambeiro

const PRECO_COVAFRAMBOESA := 8557
const GORJETA_COVAFRAMBOESA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVAFRAMBOESA)
	comprada = true

static func gorjeta_covaframboesa() -> int:
	return GORJETA_COVAFRAMBOESA if comprada else 0
