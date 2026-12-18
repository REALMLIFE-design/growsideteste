class_name QuadroDeHorarioDoPonto
extends RefCounted

## Fatia 2652: o quadro de horario do ponto escrito a giz, onde a vila decorava de cor o horario do primeiro onibus

const PRECO_QUADHORARIO := 6805
const GORJETA_QUADHORARIO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_QUADHORARIO)
	comprada = true

static func gorjeta_quadhorario() -> int:
	return GORJETA_QUADHORARIO if comprada else 0
