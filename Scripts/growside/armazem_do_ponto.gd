class_name ArmazemDoPonto
extends RefCounted

## Fatia 3686: Armazem do Ponto, O armazem do ponto de venda guardava os suprimentos da plataforma..

const PRECO_ARMAZENAGEM := 9349
const GORJETA_ARMAZENAGEM := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ARMAZENAGEM)
	comprada = true

static func gorjeta_armazenagem() -> int:
	return GORJETA_ARMAZENAGEM if comprada else 0
