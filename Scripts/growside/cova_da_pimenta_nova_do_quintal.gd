class_name CovaDaPimentaNovaDoQuintal
extends RefCounted

## Fatia 3091: a cova da pimenta nova do quintal pintou o canteirinho de vermelho na beira da janela e a visita que colheu a pimenta nova da cova levou o ardido certo da comida e cada visita rendia prata

const PRECO_COVAPIMENTANOVA := 8122
const GORJETA_COVAPIMENTANOVA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVAPIMENTANOVA)
	comprada = true

static func gorjeta_covapimentanova() -> int:
	return GORJETA_COVAPIMENTANOVA if comprada else 0
