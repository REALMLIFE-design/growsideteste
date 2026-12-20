extends Node
class_name Bicos

## Os bicos do Levi D Scott, do baixo pro alto:
## 0 - LARANJA: leva e traz pacote pro Dedé das Sementes. Grana suja.
## 1 - CARTAO CLONADO: roda o cartao. Grana suja mais gorda, Calor maior.
## 2 - LAVAGEM: troca grana suja por limpa, ficando com a porcentagem.
## Cada nivel destrava o proximo depois de 3 bicos bem feitos.

const BICOS_PARA_SUBIR := 3
const PAGAMENTO_LARANJA := 90
const PAGAMENTO_CARTAO := 220
const RENDIMENTO_LAVAGEM := 0.75
const CALOR_LARANJA := 2.0
const CALOR_CARTAO := 6.0
const CALOR_REMOVIDO_FAXINA := 12.0
const PAGAMENTO_FAXINA := 25
const PAGAMENTO_COBRADOR := 40
const PAGAMENTO_ZELADOR := 80

static var nivel := 0
static var feitos_no_nivel := 0
static var faxinas := 0
static var cobradas := 0
static var zeladas := 0

var _hud: CanvasLayer
var _painel: VBoxContainer
var _botao_menu: Button
var _rotulo: Label

func _ready() -> void:
    _hud = CanvasLayer.new()
    _hud.layer = 43
    add_child(_hud)

    _botao_menu = Button.new()
    _botao_menu.text = "BICOS"
    _botao_menu.add_theme_font_size_override("font_size", 22)
    _botao_menu.set_anchors_preset(Control.PRESET_BOTTOM_LEFT)
    _botao_menu.offset_left = 24.0
    _botao_menu.offset_right = 130.0
    _botao_menu.offset_top = -80.0
    _botao_menu.offset_bottom = -28.0
    _botao_menu.pressed.connect(_alternar_painel)
    _hud.add_child(_botao_menu)

    _montar_painel()

func _montar_painel() -> void:
    _painel = VBoxContainer.new()
    _painel.set_anchors_preset(Control.PRESET_CENTER)
    _painel.offset_left = -240.0
    _painel.offset_right = 240.0
    _painel.offset_top = -180.0
    _painel.offset_bottom = 180.0
    _painel.add_theme_constant_override("separation", 12)
    _painel.visible = false
    _hud.add_child(_painel)

    _rotulo = Label.new()
    _rotulo.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    _rotulo.add_theme_font_size_override("font_size", 20)
    _painel.add_child(_rotulo)

    _botao_bico("LARANJA (levar o pacote)", 0, _fazer_laranja)
    _botao_bico("CARTAO CLONADO", 1, _fazer_cartao)
    _botao_bico("LAVAR A GRANA", 2, _lavar)
    _botao_bico("FAXINA DO PONTO", 2, _fazer_faxina)
    _botao_bico("COBRADOR DO ONIBUS", 1, _fazer_cobrador)
    _botao_bico("ZELADOR DO PREDIO", 2, _fazer_zelador)

    var fechar := Button.new()
    fechar.text = "FECHAR"
    fechar.add_theme_font_size_override("font_size", 20)
    fechar.pressed.connect(_alternar_painel)
    _painel.add_child(fechar)

func _botao_bico(texto: String, nivel_minimo: int, acao: Callable) -> void:
    var b := Button.new()
    b.text = texto if nivel >= nivel_minimo else "%s (bloqueado)" % texto
    b.disabled = nivel < nivel_minimo
    b.add_theme_font_size_override("font_size", 22)
    b.pressed.connect(acao)
    _painel.add_child(b)

func _alternar_painel() -> void:
    _painel.visible = not _painel.visible
    if _painel.visible:
        _atualizar_painel()

func _atualizar_painel() -> void:
    _rotulo.text = "Bicos do Levi (nivel %d)  |  grana suja: %s" % [
        nivel, Grana.formatar_suja()]
    for filho in _painel.get_children():
        if filho is Button and filho.text.contains("CARTAO"):
            filho.disabled = nivel < 1
            if nivel < 1:
                filho.text = "CARTAO CLONADO (bloqueado)"
        if filho is Button and filho.text.contains("LAVAR"):
            filho.disabled = nivel < 2 or Grana.grana_suja <= 0
            if nivel < 2:
                filho.text = "LAVAR A GRANA (bloqueado)"

func _fazer_laranja() -> void:
    var aprovado: bool = await MinigamePlantio.novo(self).iniciar("bico")
    # Fatia 123 (Garrafa do Recado): com o recado decorado, o laranja paga mais.
    var pagamento := GarrafaDoRecado.pagamento_laranja() if aprovado else GarrafaDoRecado.pagamento_laranja() / 2
    Grana.grana_suja += pagamento
    Grana.grana_suja += LuvinhaDoBico.pagamento_extra(aprovado)
    Grana.grana_suja += BoneDaMadrugada.pagamento_noite() # Fatia 234: bico de madrugada paga o risco
    Grana.grana_suja += CarrinhoDoLaranja.frete() # Fatia 269: o carrinho de pipoca rende o frete do bico
    Grana.grana_suja += CestoDoLaranja.gorjeta_cesta() # Fatia 348: o cesto de vime rende a gorjeta da cesta cheia
    Grana.grana_suja += RedinhaDaFruta.porcao_pronta() # Fatia 354: a redinha da fruta rende a gorjeta da porção pronta
    Grana.grana_suja += PamonhaDoLaranja.prato_quente() # Fatia 366: a pamonha da vó rende a gorjeta do prato quente
    Grana.grana_suja += CaniveteDoLaranja.gorjeta_descascar() # Fatia 417: o canivete rende a gorjeta da descascada rápida
    if aprovado:
        Grana.grana_suja += GuaritaDaBoqueira.gorjeta_bico() # Fatia 300: a guarita segura a boqueira e rende +R$16
    Calor.adicionar(CALOR_LARANJA)
    _subir_de_nivel()
    _painel.visible = false

func _fazer_cartao() -> void:
    if nivel < 1:
        return
    var aprovado: bool = await MinigamePlantio.novo(self).iniciar("bico")
    # Fatia 122 (Apostila da Praca): lendo a apostila, o cartao paga mais.
    var pagamento := ApostilaDaPraca.pagamento_cartao() if aprovado else ApostilaDaPraca.pagamento_cartao() / 2
    Grana.grana_suja += pagamento
    Grana.grana_suja += LeitorDaMadrugada.pagamento_noite() # Fatia 235: cartao de madrugada passa mais facil
    if aprovado:
        Grana.grana_suja += ChipDoCartao.gorjeta_bico() # Fatia 301: o chip limpo rende +R$18 de gorjeta
        Grana.grana_suja += BolsinhaDoCartao.agradecimento() # Fatia 333: a bolsinha de lona rende o agradecimento do cash
    ContratosDoChefao.registrar_progresso("cartao", 1)
    Calor.adicionar(CALOR_CARTAO)
    _subir_de_nivel()
    _painel.visible = false

func _lavar() -> void:
    if nivel < 2 or Grana.grana_suja <= 0:
        return
    var limpo := int(Grana.grana_suja * RENDIMENTO_LAVAGEM)
    Grana.adicionar(limpo)
    Grana.adicionar(BaldeDaLavagem.bonus()) # Fatia 270: o balde de sabão de coco rende o bônus da lavagem
    Grana.adicionar(PeneiraDaLavagem.sobra_lavagem()) # Fatia 302: a peneira coa a espuma e deixa +R$22 de sobra
    Grana.adicionar(EsponjaDoTanque.espuma_extra()) # Fatia 351: a esponja do tanque rende o bônus da espuma
    Grana.adicionar(PrendedorDaCorda.roupa_seca()) # Fatia 367: o prendedor segura a roupa no varal e rende o bônus da roupa seca
    Grana.adicionar(TorneiraDaLavagem.agua_forte()) # Fatia 382: a torneira de água forte rende a gorjeta do enxágue rápido
    Grana.adicionar(EsponjaDaLavagem.gorjeta_esponja()) # Fatia 404: a esponja dupla face rende a gorjeta do brilho de espuma
    Grana.adicionar(CeraDoCapô.gorjeta_cera()) # Fatia 435: a cera de carnaúba rende a gorjeta do carro espelhando
    Grana.grana_suja = 0
    ContratosDoChefao.registrar_progresso("lavagem", 1)
    _painel.visible = false

func _fazer_faxina() -> void:
    if nivel < 2:
        return
    var aprovado: bool = await MinigamePlantio.novo(self).iniciar("bico")
    if aprovado:
        # Fatia 124 (Luva de Couro): com a luva, a faxina esfrega mais Calor.
        Calor.nivel = maxf(Calor.nivel - LuvaDeCouro.calor_removido(), 0.0)
        Calor.nivel = maxf(Calor.nivel - VassouraDaMadrugada.calor_noite(), 0.0) # Fatia 236: faxina de madrugada esfrega fundo
    Grana.grana_suja += PAGAMENTO_FAXINA if aprovado else PAGAMENTO_FAXINA / 2
    Grana.grana_suja += SabaoDaFaxina.bonus_extra(aprovado)
    Grana.adicionar(FardoDoFaxineiro.gorjeta()) # Fatia 284: faxina aprovada deixa a gorjeta do fardo
    Grana.adicionar(CeraDaFaxina.brilho_piso()) # Fatia 349: a cera do piso rende a gorjeta do brilho
    Grana.adicionar(RodoDaFaxina.piso_seco()) # Fatia 355: o rodo de borracha rende a gorjeta do piso seco
    Grana.adicionar(EsfregaoDaFaxina.brilho_fundo()) # Fatia 362: o esfregão da vó rende a gorjeta do brilho fundo
    Grana.adicionar(FlanelaDaFaxina.espelho_polido()) # Fatia 371: a flanela da vó rende a gorjeta do espelho polido
    Grana.adicionar(LustraVidroDaFaxina.lustra_vidro()) # Fatia 374: o lustra-vidro rende a gorjeta do vidro brilhante
    Grana.adicionar(BaldinhoDaFaxina.gorjeta_baldinho()) # Fatia 422: o baldinho de roda rende a gorjeta do serviço completo
    Grana.adicionar(PalhaDeAco.gorjeta_palha()) # Fatia 498: a palha de aço rende a gorjeta do lustre final
    faxinas += 1
    _painel.visible = false

func _fazer_cobrador() -> void:
    if nivel < 1:
        return
    var aprovado: bool = await MinigamePlantio.novo(self).iniciar("bico")
    # Fatia 125 (Estojo do Cobrador): com o estojo de trocado, a catraca paga mais.
    Grana.adicionar(EstojoDoCobrador.pagamento_cobrador() if aprovado else EstojoDoCobrador.pagamento_cobrador() / 2)
    if aprovado and LuvaDoCobrador.comprada:
        Grana.adicionar(LuvaDoCobrador.gorjeta_extra()) # Fatia 207: a luva de couro engorda o bico
    Grana.adicionar(FichaDoOnibus.gorjeta_noite()) # Fatia 237: o bonde da madrugada deixa gorjeta
    if aprovado:
        Grana.adicionar(PassagemDoBonde.extra_bico()) # Fatia 298: a passagem carimbada rende +R$14 no bico
    Grana.adicionar(AdesivoDoOnibus.som_da_linha()) # Fatia 353: o adesivo de banda rende o gorjeta do som da linha
    Grana.adicionar(OleoDaCatraca.giro_macio()) # Fatia 368: o óleo da catraca rende o bônus do giro macio
    Grana.adicionar(CartazDaLinha.cartaz_na_parada()) # Fatia 387: o cartaz da linha rende a gorjeta do fregues do bonde
    Grana.adicionar(FitaDaCatraca.gorjeta_fila()) # Fatia 405: a fita zebrada da catraca rende a gorjeta da fila organizada
    cobradas += 1
    _painel.visible = false

func _fazer_zelador() -> void:
    if nivel < 2:
        return
    var aprovado: bool = await MinigamePlantio.novo(self).iniciar("bico")
    # Fatia 126 (Chaveiro do Sindicato): com o chaveiro, o zelador paga mais.
    Grana.adicionar(ChaveiroDoSindicato.pagamento_zelador() if aprovado else ChaveiroDoSindicato.pagamento_zelador() / 2)
    if aprovado:
        Grana.adicionar(AguaDoZelador.gorjeta_extra())
    Grana.adicionar(LanternaDoZelador.gorjeta_noite()) # Fatia 238: a ronda da madrugada deixa gorjeta
    if aprovado:
        Grana.adicionar(RodinhoDoCorredor.extra_ronda()) # Fatia 299: o rodinho engorda a ronda em +R$13
        Grana.adicionar(FitaZebrada.ronda_oficial()) # Fatia 352: a fita zebrada rende o gorjeta da ronda oficial
        Grana.adicionar(PassadeiraDoZelador.ronda_polido()) # Fatia 364: a passadeira encerada rende o gorjeta do polido
        Grana.adicionar(EstopaDoZelador.brilho_estopa()) # Fatia 386: a estopa de algodão rende a gorjeta do brilho final
        Grana.adicionar(CapachoDoZelador.gratidao_capacho()) # Fatia 396: o capacho novo rende a gratidão da entrada
        Grana.adicionar(TalcoDoCorredor.gorjeta_talco()) # Fatia 451: a latinha de talco rende a gorjeta da ronda fresca
        Grana.adicionar(EspiralDoZelador.gorjeta_espiral()) # Fatia 517: a espiral rende a gorjeta do turno anotado até o fim
        Grana.adicionar(BaldeDoZelador.gorjeta_balde()) # Fatia 565: o balde rende a gorjeta do corredor que ficou seco
    zeladas += 1
    _painel.visible = false

func _subir_de_nivel() -> void:
    if nivel >= 2:
        return
    feitos_no_nivel += 1
    if feitos_no_nivel >= BICOS_PARA_SUBIR:
        feitos_no_nivel = 0
        nivel += 1
