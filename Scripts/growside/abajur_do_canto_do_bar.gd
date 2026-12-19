class_name AbajurDoCantoDoBar
extends RefCounted

## Fatia 3607: Abajur do Canto do Bar, O abajur do canto do bar criava uma luz acolhedora para a conversa da visita..

const PRECO_LUZ := 9270
const GORJETA_LUZ := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LUZ)
	comprada = true

static func gorjeta_luz() -> int:
	return GORJETA_LUZ if comprada else 0
