class_name CanecoDeAluminioDaAdega
extends RefCounted

## Fatia 2485: O caneco de aluminio da adega, amassado de queda antiga, que congela mais rapido que qualquer copo da casa.

const PRECO_canalu := 6304
const GORJETA_canalu := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_canalu)
	comprada = true

static func gorjeta_canalu() -> int:
	return GORJETA_canalu if comprada else 0
