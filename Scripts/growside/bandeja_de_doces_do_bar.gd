class_name BandejaDeDocesDoBar
extends RefCounted

## Fatia 3577: Bandeja de Doces do Bar, A bandeja de doces do bar começo a noite com doces quentinhos para a visita..

const PRECO_DOCES := 9240
const GORJETA_DOCES := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_DOCES)
	comprada = true

static func gorjeta_doces() -> int:
	return GORJETA_DOCES if comprada else 0
