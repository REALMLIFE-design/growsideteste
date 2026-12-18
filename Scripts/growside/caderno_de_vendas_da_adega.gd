class_name CadernoDeVendasDaAdega
extends RefCounted

## Fatia 1965: o caderno de vendas da adega anotava as fiadas do mes com a letra firme do dono e o fregues que olhava no caderno de vendas da adega pagava a fiado sem atraso e cada visita rendia prata

const PRECO_CADERNOVENDAS := 4744
const GORJETA_CADERNOVENDAS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CADERNOVENDAS)
	comprada = true

static func gorjeta_cadernovendas() -> int:
	return GORJETA_CADERNOVENDAS if comprada else 0
