class_name CaixaDoJornalDaEsquina
extends RefCounted

## Fatia 2974: a caixa do jornal da esquina de madeira forrada guarda o jornal da semana pra leitura da fila e a visita que puxou da caixa do jornal emprestou o noticiário pra banca toda e cada visita rendia prata

const PRECO_CAIXAJORNAL := 7771
const GORJETA_CAIXAJORNAL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CAIXAJORNAL)
	comprada = true

static func gorjeta_caixajornal() -> int:
	return GORJETA_CAIXAJORNAL if comprada else 0
