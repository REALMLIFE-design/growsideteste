class_name FaixaDeDestaquesDaEsquina
extends RefCounted

## Fatia 3920: Faixa de Destaques da Esquina, A faixa de destaques da esquina exibia as ofertas da banca..

const PRECO_DESTAQUES := 9583
const GORJETA_DESTAQUES := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_DESTAQUES)
	comprada = true

static func gorjeta_destaques() -> int:
	return GORJETA_DESTAQUES if comprada else 0
