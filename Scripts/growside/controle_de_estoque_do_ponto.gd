class_name ControleDeEstoqueDoPonto
extends RefCounted

## Fatia 3726: Controle de Estoque do Ponto, O controle de estoque do ponto de venda organizava os suprimentos da plataforma..

const PRECO_CONTROLE := 9389
const GORJETA_CONTROLE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CONTROLE)
	comprada = true

static func gorjeta_controle() -> int:
	return GORJETA_CONTROLE if comprada else 0
