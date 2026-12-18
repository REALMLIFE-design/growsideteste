class_name CadernoDeDebitoDoBar
extends RefCounted

## Fatia 1863: o caderno de débito do bar anotava a confiança na letra apressada do dono e o fregues que assava o caderno de débito do bar quitava a página no dia do pagamento e cada visita rendia prata

const PRECO_debito := 4438
const GORJETA_debito := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_debito)
	comprada = true

static func gorjeta_debito() -> int:
	return GORJETA_debito if comprada else 0
