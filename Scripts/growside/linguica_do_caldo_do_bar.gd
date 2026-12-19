class_name LinguicaDoCaldoDoBar
extends RefCounted

## Fatia 3398: A linguiça fatiada no caldo, que murcha de boa e rende briga de garfo na mesa do bar.

const PRECO_LINGUICACALDO := 9043
const GORJETA_LINGUICACALDO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LINGUICACALDO)
	comprada = true

static func gorjeta_linguicacaldo() -> int:
	return GORJETA_LINGUICACALDO if comprada else 0
