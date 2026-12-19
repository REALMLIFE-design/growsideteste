class_name UmidimetroDoAdega
extends RefCounted

## Fatia 3705: Umidimetro da Adega, O umidimetro da adega media a umidade do ar no salao de degustacao..

const PRECO_UMIDADE := 9368
const GORJETA_UMIDADE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_UMIDADE)
	comprada = true

static func gorjeta_umidade() -> int:
	return GORJETA_UMIDADE if comprada else 0
