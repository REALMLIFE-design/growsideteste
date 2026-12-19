class_name GuicheDeEmbarqueDoPontoLote4064
extends RefCounted

## Fatia 4064: Guiche de Embarque do Ponto, O guiche de embarque do ponto organizava as passagens da linha..

const PRECO_GUICHE_EMBARQUE_4064 := 9727
const GORJETA_GUICHE_EMBARQUE_4064 := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GUICHE_EMBARQUE_4064)
	comprada = true

static func gorjeta_guiche_embarque_4064() -> int:
	return GORJETA_GUICHE_EMBARQUE_4064 if comprada else 0
