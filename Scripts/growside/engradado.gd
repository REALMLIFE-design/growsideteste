extends RefCounted
class_name EngradadoDaBanca

## Fatia 185: o engradado da banca, comprado na Loja por R$180: o
## engradado de refrigerante gelado que o Nino encosta na mesa do
## banquete — junto com o churrasco, cada servidor da equipe sobe 2
## pontos de vínculo em vez de 1. Quem bebe da roda trabalha dobrado.

const PRECO_ENGRADADO := 180
const VINCULO_EXTRA := 1

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_ENGRADADO):
		return false
	comprada = true
	return true

static func vinculo_extra() -> int:
	if comprada:
		return VINCULO_EXTRA
	return 0
