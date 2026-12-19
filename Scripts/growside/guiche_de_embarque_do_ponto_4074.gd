class_name GuicheDeEmbarqueDoPontoLote4074
extends RefCounted

## Fatia 4074: Guiche de Embarque do Ponto, O guiche de embarque do ponto organizava as passagens da linha..

const PRECO_GUICHE_EMBARQUE_4074 := 9737
const GORJETA_GUICHE_EMBARQUE_4074 := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GUICHE_EMBARQUE_4074)
	comprada = true

static func gorjeta_guiche_embarque_4074() -> int:
	return GORJETA_GUICHE_EMBARQUE_4074 if comprada else 0
