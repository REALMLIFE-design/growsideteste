class_name GuicheDeEmergenciaDoPonto
extends RefCounted

## Fatia 4004: Guiche de Emergencia do Ponto, O guiche de emergencia do ponto organizava as passagens da linha..

const PRECO_GUICHE_EMERGENCIA := 9667
const GORJETA_GUICHE_EMERGENCIA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GUICHE_EMERGENCIA)
	comprada = true

static func gorjeta_guiche_emergencia() -> int:
	return GORJETA_GUICHE_EMERGENCIA if comprada else 0
