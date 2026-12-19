class_name CompartimentoDeAcessoriosDoAdega
extends RefCounted

## Fatia 3751: Compartimento de Acessorios da Adega, O compartimento de acessorios da adega guardava os itens de degustacao..

const PRECO_ACESSORIOS := 9414
const GORJETA_ACESSORIOS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ACESSORIOS)
	comprada = true

static func gorjeta_acessorios() -> int:
	return GORJETA_ACESSORIOS if comprada else 0
