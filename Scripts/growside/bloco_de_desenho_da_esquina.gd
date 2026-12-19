class_name BlocoDeDesenhoDaEsquina
extends RefCounted

## Fatia 3724: Bloco de Desenho da Esquina, O bloco de desenho da esquina animava as criancas da visita..

const PRECO_DESENHO := 9387
const GORJETA_DESENHO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_DESENHO)
	comprada = true

static func gorjeta_desenho() -> int:
	return GORJETA_DESENHO if comprada else 0
