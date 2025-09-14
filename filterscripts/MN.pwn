//multinombres by Lucas jsjs.
#include <a_samp>

public OnFilterScriptInit()
{
    print("\n--------------------------------------");
    print("--------------MultiName by Lucas-----------------");
    print("--------------El q lo lee es gei--------\n");
    SetTimer("HostNameUpdate",3000,1);
    SetTimer("MapNameUpdate",5000,1);
    return 1;
}

forward HostNameUpdate();
public HostNameUpdate()
{
    new RandomGo = random(6);
    switch(RandomGo) {
        case 0: SendRconCommand("hostname  [ESP] Understand - Juego de rol [0.3.7 - RC4]"); //(No Borres El Hostname O No Funcionara)
        case 1: SendRconCommand("hostname  Undertstand - Vive tu mundo!");
        case 2: SendRconCommand("hostname  Understand Roleplay - Rol desde 2016");
        case 3: SendRconCommand("hostname  Understand - Juego de rol");
        case 4: SendRconCommand("hostname  Understand - Somos el summum del rol!");
        case 5: SendRconCommand("hostname  [ESP] Understand - Vive tu mundo! [0.3.7 - RC4]");
    }
    return 1;
}

forward MapNameUpdate();
public MapNameUpdate()
{
    new RandomGo = random(3);
    switch(RandomGo) {
        case 0: SendRconCommand("mapname LS");// ''MapName''
        case 1: SendRconCommand("mapname LS");
        case 2: SendRconCommand("mapname LS");
    }
    return 1;
}
