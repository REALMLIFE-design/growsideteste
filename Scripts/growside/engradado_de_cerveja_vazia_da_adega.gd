class_name EngradadoDeCervejaVaziaDaAdega
extends RefCounted

## Fatia 2000: o engradado de cerveja vazia da adega empilhava o retorno da semana com o tilintar do vidro e o fregues que devolveu o engradado de cerveja vazia da adega ganhou o desconto da dúzia e cada visita rendia prata

const PRECO_ENGRADADOVAZIA := 4849
const GORJETA_ENGRADADOVAZIA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ENGRADADOVAZIA)
	comprada = true

static func gorjeta_engradadovazia() -> int:
	return GORJETA_ENGRADADOVAZIA if comprada else 0
