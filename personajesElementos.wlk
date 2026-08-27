//Personajes
object luisa {
 var personajeActivo = mario
 method personajeActivo() = personajeActivo
 method cambiarJugador(unPersonaje) {
   personajeActivo = unPersonaje
 }
 method aparece (unElemento){
   personajeActivo.encontrar(unElemento)
 }
}

object floki {
  var arma = ballesta
  method arma() = arma 
  method cambiarDeArma(nuevaArma) {
    arma = nuevaArma
  }
  method encontrar(elemento){
    if(arma.estaCargada()){
    elemento.recibirAtaque(arma.potencia())
    arma.usar()
  }
  }
  
}

object mario {
  var recolectado = 0
  var ultimoElemento = aurora
  method valorRecolectado() = recolectado 
  method encontrar(elemento){
    elemento.recibirTrabajo() 
    recolectado = recolectado + elemento.valorQueOtorga() 
    ultimoElemento = elemento
  }
  method estaFeliz(){
    recolectado >= 50 or ultimoElemento.altura() >= 10 
  }
  
}

//Armas

object ballesta {
  var flechas = 10 
  method potencia() = 4
  method estaCargada() = flechas > 0
   method usar() {
    flechas = flechas - 1
  }
}

object jabalina {
  var estaCargada = true
  method potencia() = 30
  method estaCargada() = estaCargada
  method usar() {
    estaCargada = false
  }
}

object castillo {
  var nivelDeDefensa = 150
  method altura() = 20
  method nivelDeDefensa() = nivelDeDefensa 
  method recibirAtaque(ataque){
    nivelDeDefensa= nivelDeDefensa - ataque
  } 
  method recibirTrabajo() {
    nivelDeDefensa = 200.min(nivelDeDefensa + 20)
  }
  method valorQueOtorga() = nivelDeDefensa / 5 
}

object aurora {
  var estaViva = true
  method altura() = 1 
  method estaViva() = estaViva 
  method recibirAtaque(ataque) {
    if(ataque >= 10){
        estaViva = false
    }
  }
  method recibirTrabajo() {

  }
  method valorQueOtorga() = 15

}

object tipa {
  var altura = 8
  method altura() = altura 
  method recibirAtaque(ataque) {
    
  }
  method recibirTrabajo() {
    altura =  altura + 1
  }
  method valorQueOtorga() = altura * 2
}