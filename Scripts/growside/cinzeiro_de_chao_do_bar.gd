class_name CinzeiroDeChaoDoBar
extends RefCounted

## Fatia 2013: o cinzeiro de chao do bar recebeu a ponta da conversa demorada com o calor da lata e o fregues que apagou no cinzeiro de chao do bar voltou pra mesa da prosa e cada visita rendia prata

const PRECO_CINZEIROCHAO := 4888
const GORJETA_CINZEIROCHAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CINZEIROCHAO)
	comprada = true

static func gorjeta_cinzeirochao() -> int:
	return GORJETA_CINZEIROCHAO if comprada else 0
