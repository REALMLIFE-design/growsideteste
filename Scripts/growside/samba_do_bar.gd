class_name SambaDoBar
extends RefCounted

## Fatia 1693: o samba do bar arrebentava na caixa de som da calçada e o fregues que entrava no samba do bar puxava a roda até de madrugada e cada visita rendia prata

const PRECO_samba := 3928
const GORJETA_samba := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_samba)
	comprada = true

static func gorjeta_samba() -> int:
	return GORJETA_samba if comprada else 0
