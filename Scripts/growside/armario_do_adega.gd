class_name ArmarioDoAdega
extends RefCounted

## Fatia 3811: Armario da Adega, O armario da adega guardava os acessorios de degustacao..

const PRECO_ARMAZENAGEM := 9474
const GORJETA_ARMAZENAGEM := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ARMAZENAGEM)
	comprada = true

static func gorjeta_armazenagem() -> int:
	return GORJETA_ARMAZENAGEM if comprada else 0
