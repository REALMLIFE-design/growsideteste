class_name ApitoDaRodadaDoBar
extends RefCounted

## Fatia 1373: o apito pendurado no pescoço do dono do bar anunciava a rodada grátis da noite e a visita que ouvia o apito corria pro balcão antes do colega e cada visita rendia prata

const PRECO_APITO := 2968
const GORJETA_APITO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_APITO)
	comprada = true

static func gorjeta_apito() -> int:
	return GORJETA_APITO if comprada else 0
