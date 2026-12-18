class_name BarrilDeTintaDaAdega
extends RefCounted

## Fatia 1955: o barril de tinta da adega emprestava a cor da fachada nova pro pintor da rua e o fregues que molhava a brocha no barril de tinta da adega pintava a vitrine de domingo e cada visita rendia prata

const PRECO_barriltinta := 4714
const GORJETA_barriltinta := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_barriltinta)
	comprada = true

static func gorjeta_barriltinta() -> int:
	return GORJETA_barriltinta if comprada else 0
