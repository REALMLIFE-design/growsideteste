class_name BoquilhaDoBarrilDoAdego
extends RefCounted

## Fatia 3200: boquilha de lata que afina o fio da gelada servida

const PRECO_BOQUILHABARRIL := 8449
const GORJETA_BOQUILHABARRIL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BOQUILHABARRIL)
	comprada = true

static func gorjeta_boquilhabarril() -> int:
	return GORJETA_BOQUILHABARRIL if comprada else 0
