extends RefCounted
class_name RelogioDaVo

## Fatia 141: o relógio da vó, comprado na Loja por R$220: aquele
## relógio de pulso que a vó deixou na gaveta — emprestado pro
## caderninho do fiado, o prazo da dívida corre 450s em vez de 300s
## antes de virar atraso.

const PRECO_RELOGIO := 220
const PRAZO_COM_RELOGIO := 450.0
const PRAZO_PADRAO := 300.0

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_RELOGIO):
		return false
	comprada = true
	return true

static func prazo_segundos() -> float:
	if comprada:
		return PRAZO_COM_RELOGIO
	return FiadoDoCorredor.PRAZO_SEGUNDOS
