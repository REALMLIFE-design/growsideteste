class_name CaixoteDaUvaDaEsquina
extends RefCounted

## Fatia 3059: o caixote da uva da esquina chegou da feira com o cacho gelado da madrugada e a visita que abriu o caixote da uva provou o primeiro grão da banca e cada visita rendia prata

const PRECO_CAIXOTEUVA := 8026
const GORJETA_CAIXOTEUVA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CAIXOTEUVA)
	comprada = true

static func gorjeta_caixoteuva() -> int:
	return GORJETA_CAIXOTEUVA if comprada else 0
