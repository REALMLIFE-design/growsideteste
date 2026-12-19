class_name GaveteiroDoAdega
extends RefCounted

## Fatia 3711: Gaveteiro da Adega, O gaveteiro da adega guardava os acessorios de degustacao da dona..

const PRECO_GAVETAS := 9374
const GORJETA_GAVETAS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GAVETAS)
	comprada = true

static func gorjeta_gavetas() -> int:
	return GORJETA_GAVETAS if comprada else 0
