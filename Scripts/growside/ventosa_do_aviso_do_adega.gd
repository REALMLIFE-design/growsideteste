class_name VentosaDoAvisoDoAdega
extends RefCounted

## Fatia 3571: Ventosa do Aviso da Adega, A ventosa do aviso da adega segurava o cartel de precos mesmo com a porta abierta..

const PRECO_AVISO := 9234
const GORJETA_AVISO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_AVISO)
	comprada = true

static func gorjeta_aviso() -> int:
	return GORJETA_AVISO if comprada else 0
