class_name VasoDePlantaDoPonto
extends RefCounted

## Fatia 2632: o vaso de planta na janela do ponto, uma samambaia que sobrevive a tudo e da clima pra sala de espera

const PRECO_VASOPLANTA := 6745
const GORJETA_VASOPLANTA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_VASOPLANTA)
	comprada = true

static func gorjeta_vasoplanta() -> int:
	return GORJETA_VASOPLANTA if comprada else 0
