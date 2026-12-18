class_name AbridorDoBolsoDoBar
extends RefCounted

## Fatia 1943: o abridor do bolso do bar estalava a tampa no caixo do avental do dono e o fregues que ouvia o abridor do bolso do bar já erguia a caneca no meio da conversa e cada visita rendia prata

const PRECO_abridorbolso := 4678
const GORJETA_abridorbolso := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_abridorbolso)
	comprada = true

static func gorjeta_abridorbolso() -> int:
	return GORJETA_abridorbolso if comprada else 0
