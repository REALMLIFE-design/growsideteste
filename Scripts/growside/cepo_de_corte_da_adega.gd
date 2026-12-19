class_name CepoDeCorteDaAdega
extends RefCounted

## Fatia 1315: o cepo de madeira nobre na bancada da adega fatiava a cebola do tira-gosto na hora e o cheiro do corte abria o apetite da mesa e cada visita rendia prata

const PRECO_CEPO := 2794
const GORJETA_CEPO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CEPO)
	comprada = true

static func gorjeta_cepo() -> int:
	return GORJETA_CEPO if comprada else 0
