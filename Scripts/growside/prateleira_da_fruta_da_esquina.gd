class_name PrateleiraDaFrutaDaEsquina
extends RefCounted

## Fatia 3064: a prateleira da fruta da esquina de tabuada fina segurava a vitrine sem tortar a perna e a visita que vistoriou a prateleira da fruta endireitou a banca toda da manha e cada visita rendia prata

const PRECO_PRATELEIRAFRUTA := 8041
const GORJETA_PRATELEIRAFRUTA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PRATELEIRAFRUTA)
	comprada = true

static func gorjeta_prateleirafruta() -> int:
	return GORJETA_PRATELEIRAFRUTA if comprada else 0
