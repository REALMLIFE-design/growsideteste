class_name CaixaDeSomDaEsquina
extends RefCounted

## Fatia 1235: a caixa de som no parapeito da esquina tocava o pagode do Nino baixinho e a visita parava o pe no chao e ficava ouvindo e cada visita rendia prata

const PRECO_SOM := 2566
const GORJETA_SOM := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SOM)
	comprada = true

static func gorjeta_som() -> int:
	return GORJETA_SOM if comprada else 0
