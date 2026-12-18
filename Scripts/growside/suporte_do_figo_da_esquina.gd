class_name SuporteDoFigoDaEsquina
extends RefCounted

## Fatia 3359: O suporte de pau da banca do figo, segurando o prato de degustacao que atrai o fregues curioso.

const PRECO_SUPORTEFIGO := 8926
const GORJETA_SUPORTEFIGO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SUPORTEFIGO)
	comprada = true

static func gorjeta_suportefigo() -> int:
	return GORJETA_SUPORTEFIGO if comprada else 0
