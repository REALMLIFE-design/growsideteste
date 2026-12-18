class_name CaixaDeFerramentaDoQuintal
extends RefCounted

## Fatia 2651: a caixa de ferramenta do quintal do seu Lino, martel, chave e seringa de oleo virando conserto de tudo

const PRECO_CAIXAFERR := 6802
const GORJETA_CAIXAFERR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CAIXAFERR)
	comprada = true

static func gorjeta_caixaferr() -> int:
	return GORJETA_CAIXAFERR if comprada else 0
