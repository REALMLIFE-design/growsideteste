class_name CancelasDeAcessoDoPonto
extends RefCounted

## Fatia 3874: Cancelas de Acesso do Ponto, As cancelas de acesso do ponto guiavam a fila de embarque..

const PRECO_ACESSO_3874 := 9537
const GORJETA_ACESSO_3874 := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ACESSO_3874)
	comprada = true

static func gorjeta_acesso_3874() -> int:
	return GORJETA_ACESSO_3874 if comprada else 0
