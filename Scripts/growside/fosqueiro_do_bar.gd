class_name FosqueiroDoBar
extends RefCounted

## Fatia 1713: o fósqueiro do bar acendia o cigarro da prosa no balcão e o fregues que pedia o fogo do fósqueiro do bar puxava o assunto da noite e cada visita rendia prata

const PRECO_fosqueiro := 3988
const GORJETA_fosqueiro := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_fosqueiro)
	comprada = true

static func gorjeta_fosqueiro() -> int:
	return GORJETA_fosqueiro if comprada else 0
