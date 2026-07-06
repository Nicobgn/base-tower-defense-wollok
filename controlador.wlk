import wollok.game.*
import enemigos.*
import estructuras.*

class Partida {
  const dificultad
  const torres = []
  var numeroOleadaActual = 1
  var oleadaActual = null
  const tickDeDefensa = game.tick(1000, { self.ataqueDeTorres() }, false)
  const tickDeActualizacion = game.tick(1000, { self.actualizar() }, false)
  var monedasObtenidas = 10
  var monedasGastadas = 0
  
  method crearOleada(numero) = new Oleada(
    numero = numero,
    dificultad = dificultad,
    camino = controladorDePartida.camino(),
    partida = self
  )
  
  method monedasActuales() = monedasObtenidas - monedasGastadas
  
  method gastarMonedas(cantidad) {
    if (self.monedasActuales() >= cantidad) {
      monedasGastadas += cantidad
    }
  }
  
  method obtenerMonedas(cantidad) {
    monedasObtenidas += cantidad
  }
  
  method ataqueDeTorres() {
    oleadaActual.recibirAtaqueDe(torres)
  }
  
  method actualizar() {
    if (oleadaActual.estaFinalizada()) self.avanzarOTerminar()
  }
  
  method avanzarOTerminar() {
    oleadaActual.detener()
    
    if (self.quedanOleadasPorJugar()) {
      numeroOleadaActual += 1
      
      oleadaActual = self.crearOleada(numeroOleadaActual)
      
      oleadaActual.iniciar()
    } else {
      self.detener()
    }
  }
  
  method quedanOleadasPorJugar() = numeroOleadaActual < (dificultad * 2)
  
  method iniciar() {
    oleadaActual = self.crearOleada(numeroOleadaActual)
    tickDeDefensa.start()
    tickDeActualizacion.start()
    oleadaActual.iniciar()
  }
  
  method detener() {
    tickDeDefensa.stop()
    tickDeActualizacion.stop()
    oleadaActual.detener()
  }
  
  method intentarMejorarTorre(torre) {
    if (self.monedasActuales() >= torre.valorDeMejora()) {
      self.gastarMonedas(torre.valorDeMejora())
      torre.mejorar(dificultad)
    }
  }
  
  method tieneTorreEn(posicion) = torres.any(
    { torre => torre.position() == posicion }
  )
  
  method torreEn(posicion) = torres.filter(
    { torre => torre.position() == posicion }
  ).first()
  
  method intentarColocarTorreEn(posicion) {
    const torre = creadorDeTorres.generarObelisco(posicion)
    
    if (self.monedasActuales() >= torre.valorDeMejora()) {
      self.gastarMonedas(torre.valorDeMejora())
      torre.invocar()
      torres.add(torre)
    }
  }
  
  method intentarAccionSobreTorreEn(posicion) {
    if (self.tieneTorreEn(posicion)) self.intentarMejorarTorre(
        self.torreEn(posicion)
      )
    else self.intentarColocarTorreEn(posicion)
  }
}

class Oleada {
  const dificultad
  const numero
  const camino
  const partida
  const enemigos = []
  var enemigosGenerados = 0
  const tickDeGeneracion = game.tick(750, { self.generarEnemigos() }, false)
  const tickDeActualizacion = game.tick(
    1000,
    { self.actualizarEnemigos() },
    false
  )
  
  method enemigosAGenerar() = numero * 15
  
  method enemigosVivos() = enemigos.filter({ e => e.estaVivo() })
  
  method quedanEnemigosPorGenerar() = enemigosGenerados < self.enemigosAGenerar()
  
  method quedanEnemigosVivos() = enemigos.any({ e => e.estaVivo() })
  
  method estaFinalizada() = (!self.quedanEnemigosPorGenerar()) && (!self.quedanEnemigosVivos())
  
  method generarEnemigos() {
    if (self.quedanEnemigosPorGenerar() && ((enemigosGenerados % 15) != 0)) {
      enemigosGenerados += 1
      
      const enemigo = creadorDeEnemigos.generarEnemigo(dificultad, camino)
      
      enemigos.add(enemigo)
    } else {
      if (self.quedanEnemigosPorGenerar()) self.generarSuperEnemigo()
    }
  }
  
  method generarSuperEnemigo() {
    if (self.quedanEnemigosPorGenerar()) {
      enemigosGenerados += 1
      
      const enemigo = creadorDeEnemigos.generarMiniJefe(dificultad, camino)
      
      enemigos.add(enemigo)
    }
  }
  
  method actualizarEnemigos() {
    enemigos.forEach({ e => e.actualizar(partida) })
  }
  
  method recibirAtaqueDe(torres) {
    torres.forEach({ torre => torre.atacar(self.enemigosVivos(), partida) })
  }
  
  method iniciar() {
    tickDeGeneracion.start()
    tickDeActualizacion.start()
  }
  
  method detener() {
    tickDeGeneracion.stop()
    tickDeActualizacion.stop()
  }
}

object controladorDePartida {
  var dificultad = 1
  var partida = null
  const camino = [
    game.at(0, 12),
    game.at(1, 12),
    game.at(2, 12),
    game.at(3, 12),
    game.at(4, 12),
    game.at(5, 12),
    game.at(5, 11),
    game.at(5, 10),
    game.at(6, 10),
    game.at(7, 10),
    game.at(8, 10),
    game.at(9, 10),
    game.at(9, 11),
    game.at(10, 11),
    game.at(11, 11),
    game.at(11, 12),
    game.at(12, 12),
    game.at(13, 12),
    game.at(14, 12),
    game.at(14, 11),
    game.at(14, 10),
    game.at(14, 9),
    game.at(14, 8),
    game.at(14, 7),
    game.at(14, 6),
    game.at(13, 6),
    game.at(12, 6),
    game.at(11, 6),
    game.at(10, 6),
    game.at(10, 5),
    game.at(9, 5),
    game.at(8, 5),
    game.at(7, 5),
    game.at(6, 5),
    game.at(6, 6),
    game.at(5, 6),
    game.at(4, 6),
    game.at(3, 6),
    game.at(3, 5),
    game.at(3, 4),
    game.at(3, 3),
    game.at(3, 2),
    game.at(3, 1),
    game.at(4, 1),
    game.at(5, 1),
    game.at(6, 1),
    game.at(7, 1),
    game.at(8, 1),
    game.at(8, 0),
    game.at(9, 0),
    game.at(10, 0),
    game.at(11, 0),
    game.at(12, 0),
    game.at(13, 0),
    game.at(14, 0),
    game.at(14, 1),
    game.at(15, 1),
    game.at(16, 1),
    game.at(17, 1),
    game.at(18, 1),
    game.at(19, 1),
    game.at(20, 1)
  ]
  
  method camino() = camino
  
  method hayPartidaActiva() = partida != null
  
  method dificultadActual() = dificultad
  
  method aumentarDificultad() {
    if (!self.hayPartidaActiva()) {
      dificultad += 1
    }
  }
  
  method disminuirDificultad() {
    if ((!self.hayPartidaActiva()) && (dificultad > 1)) {
      dificultad -= 1
    }
  }
  
  method iniciarPartida() {
    if (!self.hayPartidaActiva()) {
      cursorDeTorres.reiniciar()
      casaRosada.reiniciar()
      partida = new Partida(dificultad = dificultad)
      partida.iniciar()
    }
  }
  
  method iniciarNuevaPartida() {
    if (self.hayPartidaActiva()) partida.detener()
    
    cursorDeTorres.reiniciar()
    casaRosada.reiniciar()
    partida = new Partida(dificultad = dificultad)
    partida.iniciar()
  }
  
  method partidaActual() = partida
  
  method moverCursorSiguiente() {
    if (self.hayPartidaActiva()) cursorDeTorres.moverSiguiente()
  }
  
  method moverCursorAnterior() {
    if (self.hayPartidaActiva()) cursorDeTorres.moverAnterior()
  }
  
  method accionarTorreSeleccionada() {
    if (self.hayPartidaActiva()) partida.intentarAccionSobreTorreEn(
        cursorDeTorres.position()
      )
  }
}