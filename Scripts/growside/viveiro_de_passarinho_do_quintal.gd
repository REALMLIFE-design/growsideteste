class_name ViveiroDePassarinhoDoQuintal
extends RefCounted

## Fatia 2416: O viveiro de tela no alto do quintal, onde o canario aprendeu a assobiar o mesmo verso do comercial de radio que ninguem mais esquece.

const PRECO_viveiro := 6097
const GORJETA_viveiro := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_viveiro)
	comprada = true

static func gorjeta_viveiro() -> int:
	return GORJETA_viveiro if comprada else 0
