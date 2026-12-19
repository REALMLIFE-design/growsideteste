class_name VentosaDoAvisoDaEsquina
extends RefCounted

## Fatia 3540: Ventosa do aviso, a ventosa do aviso na esquina segurava o recado na parede e resistia a chuva.

const PRECO_AVISO := 9203
const GORJETA_AVISO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_AVISO)
	comprada = true

static func gorjeta_aviso() -> int:
	return GORJETA_AVISO if comprada else 0
