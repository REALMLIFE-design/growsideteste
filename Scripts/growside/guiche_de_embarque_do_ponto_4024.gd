class_name GuicheDeEmbarqueDoPontoLote4024
extends RefCounted

## Fatia 4024: Guiche de Embarque do Ponto, O guiche de embarque do ponto organizava as passagens da linha..

const PRECO_GUICHE_EMBARQUE_4024 := 9687
const GORJETA_GUICHE_EMBARQUE_4024 := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GUICHE_EMBARQUE_4024)
	comprada = true

static func gorjeta_guiche_embarque_4024() -> int:
	return GORJETA_GUICHE_EMBARQUE_4024 if comprada else 0
