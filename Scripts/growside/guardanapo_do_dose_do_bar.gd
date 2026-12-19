class_name GuardanapoDoDoseDoBar
extends RefCounted

## Fatia 3103: o guardanapo do dose do bar dobrado em quatro servia de pousada pro copo da rodada e a visita que apoiou no guardanapo do dose deixou o balcao limpo da noite e cada visita rendia prata

const PRECO_GUARDANAPODOSE := 8158
const GORJETA_GUARDANAPODOSE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GUARDANAPODOSE)
	comprada = true

static func gorjeta_guardanapodose() -> int:
	return GORJETA_GUARDANAPODOSE if comprada else 0
