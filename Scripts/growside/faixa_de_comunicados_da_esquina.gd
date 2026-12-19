class_name FaixaDeComunicadosDaEsquina
extends RefCounted

## Fatia 3960: Faixa de Comunicados da Esquina, A faixa de comunicados da esquina exibia os recados da banca..

const PRECO_FAIXA_COMUNICADOS := 9623
const GORJETA_FAIXA_COMUNICADOS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FAIXA_COMUNICADOS)
	comprada = true

static func gorjeta_faixa_comunicados() -> int:
	return GORJETA_FAIXA_COMUNICADOS if comprada else 0
