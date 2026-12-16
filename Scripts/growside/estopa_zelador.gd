extends RefCounted
class_name EstopaDoZelador

## Fatia 386: a estopa de algodão que o zelador guarda no bolso do
## colete, comprada no celular por R$210: dou o brilho final no
## corredor com a estopa macia e a ronda rende a gorjeta do brilho.

const PRECO_ESTOPA := 210
const GORJETA_BRILHO := 9

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_ESTOPA):
		return false
	comprada = true
	return true

static func brilho_estopa() -> int:
	if comprada:
		return GORJETA_BRILHO
	return 0
