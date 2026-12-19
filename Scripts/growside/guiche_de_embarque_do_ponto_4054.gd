class_name GuicheDeEmbarqueDoPontoLote4054
extends RefCounted

## Fatia 4054: Guiche de Embarque do Ponto, O guiche de embarque do ponto organizava as passagens da linha..

const PRECO_GUICHE_EMBARQUE_4054 := 9717
const GORJETA_GUICHE_EMBARQUE_4054 := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GUICHE_EMBARQUE_4054)
	comprada = true

static func gorjeta_guiche_embarque_4054() -> int:
	return GORJETA_GUICHE_EMBARQUE_4054 if comprada else 0
