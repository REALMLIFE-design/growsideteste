extends RefCounted
class_name GeladeiraDoPonto

## Fatia 147: a geladeira do ponto, comprada na Loja por R$220: uma
## geladeira de bar encostada do lado do som do set. Com ela na roda,
## cada pacote fechado da adega do Levi traz 8 geladas em vez de 5 —
## o isopor rende mais e a fila do baile nem sente.

const PRECO_GELADEIRA := 220
const EXTRA_POR_PACOTE := 3

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_GELADEIRA):
		return false
	comprada = true
	return true

static func geladas_extra() -> int:
	if comprada:
		return EXTRA_POR_PACOTE
	return 0
