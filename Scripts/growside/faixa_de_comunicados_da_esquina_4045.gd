class_name FaixaDeComunicadosDaEsquinaLote4045
extends RefCounted

## Fatia 4045: Faixa de Comunicados da Esquina, A faixa de comunicados da esquina exibia os recados da banca..

const PRECO_FAIXA_COMUNICADOS_4045 := 9708
const GORJETA_FAIXA_COMUNICADOS_4045 := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FAIXA_COMUNICADOS_4045)
	comprada = true

static func gorjeta_faixa_comunicados_4045() -> int:
	return GORJETA_FAIXA_COMUNICADOS_4045 if comprada else 0
