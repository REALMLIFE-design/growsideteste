class_name FaixaDeAvisosDaEsquina
extends RefCounted

## Fatia 3930: Faixa de Avisos da Esquina, A faixa de avisos da esquina exibia os recados da banca..

const PRECO_FAIXA_AVISOS := 9593
const GORJETA_FAIXA_AVISOS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FAIXA_AVISOS)
	comprada = true

static func gorjeta_faixa_avisos() -> int:
	return GORJETA_FAIXA_AVISOS if comprada else 0
