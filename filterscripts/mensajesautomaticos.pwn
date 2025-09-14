#include <a_samp>
#define naranja 0xFF8600FF
forward MensajesAleatorios();
new MensajesTimer;
new Mensajes[][] =
{
    {"{20b2aa}Nuestro equipo de Staff esta para ayudarte, usa /duda o /mp."},//copia esta linea para poner mas mensajes, la siguiente no
    {"{20b2aa}Para comprar {7cfc00}V.I.P{20b2aa} Contactate con Lucas por /foro"},
    {"{20b2aa}¿No hay {7cfc00}Staff{20b2aa} en linea? Usa /dudag (duda global) para que los jugadores te ayuden!"},
    {"{20b2aa}¿Tenes alguna sugerencia? publicala en el foro {ff69b4}www.cat-rp.online"}
};
public OnFilterScriptInit()
{
    print("\n+==========================+");
    print("| [FS]Mensajes aleatorios  |");
    print("|           by             |");
    print("|         Gantzyo          |");
    print("+==========================+\n");
    MensajesTimer = SetTimer("MensajesAleatorios",600000, 1);//edita el 600000 para cmabiar el tiempo con el que salen( 600000 son 10 minutos)
    return 1;
}
public OnFilterScriptExit()
{
    print("\n+==========================+");
    print("| [FS]Mensajes aleatorios  |");
    print("|           by             |");
    print("|         Gantzyo          |");
    print("+==========================+\n");
    KillTimer(MensajesTimer);
    return 1;
}
public MensajesAleatorios()
{
    SendClientMessageToAll(naranja,Mensajes[random(sizeof(Mensajes))]);
    return 1;
}
