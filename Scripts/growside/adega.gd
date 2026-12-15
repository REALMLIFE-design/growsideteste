extends RefCounted
class_name AdegaDoSet

## A adega do set: um isopor de geladas que o Nino estaciona do lado do
## som. Compra o pacote fechado no armazem, vende gelada por gelada no
## meio do baile. Nao da grana de brisa, mas nunca falha, nunca esquenta
## o Calor e salva a noite quando a corrente quebra.

const PRECO_PACOTE := 80
const GELADAS_POR_PACOTE := 5
const PRECO_GELADA := 30

static var estoque := 0

static func repor() -> bool:
	if not Grana.gastar(PRECO_PACOTE):
		return false
	estoque += GELADAS_POR_PACOTE
	return true

static func vender_gelada() -> bool:
	if estoque <= 0:
		return false
	estoque -= 1
	Grana.adicionar(PRECO_GELADA)
	return true
