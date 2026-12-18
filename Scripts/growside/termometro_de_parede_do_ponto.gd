class_name TermometroDeParedeDoPonto
extends RefCounted

## Fatia 2492: O termometro de parede do ponto, que parou no numero de um dia de calor record e vira assunto de toda fila da tarde.

const PRECO_termparede := 6325
const GORJETA_termparede := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_termparede)
	comprada = true

static func gorjeta_termparede() -> int:
	return GORJETA_termparede if comprada else 0
