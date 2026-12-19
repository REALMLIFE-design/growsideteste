class_name GuicheDeInfoDoPonto
extends RefCounted

## Fatia 3879: Guiche de Info do Ponto, O guiche de info do ponto exibia os horarios da linha..

const PRECO_INFORMACOES := 9542
const GORJETA_INFORMACOES := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_INFORMACOES)
	comprada = true

static func gorjeta_informacoes() -> int:
	return GORJETA_INFORMACOES if comprada else 0
