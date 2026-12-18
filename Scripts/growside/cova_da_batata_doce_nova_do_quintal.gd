class_name CovaDaBatataDoceNovaDoQuintal
extends RefCounted

## Fatia 3131: a cova da batata doce nova do quintal ergueu a rama roxa na terra areia do morro e a visita que desenterrrou a batata doce nova da cova assou o doce da tarde na brasa e cada visita rendia prata

const PRECO_COVABATATADOCENOVA := 8242
const GORJETA_COVABATATADOCENOVA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVABATATADOCENOVA)
	comprada = true

static func gorjeta_covabatatadocenova() -> int:
	return GORJETA_COVABATATADOCENOVA if comprada else 0
