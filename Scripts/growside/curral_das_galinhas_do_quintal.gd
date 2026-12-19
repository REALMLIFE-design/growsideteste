class_name CurralDasGalinhasDoQuintal
extends RefCounted

## Fatia 1996: o curral das galinhas do quintal cacarejava no sol da manhã com a porta do poleiro aberta e a visita que alimentou no curral das galinhas do quintal achou o ovo quente do ninho e cada visita rendia prata

const PRECO_CURRALGALINHAS := 4837
const GORJETA_CURRALGALINHAS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CURRALGALINHAS)
	comprada = true

static func gorjeta_curralgalinhas() -> int:
	return GORJETA_CURRALGALINHAS if comprada else 0
