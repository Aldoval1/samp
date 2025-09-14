/*
Créditos para MrDave.
Contacto: www.facebook.com/mrdavesamp/
*/

#include <a_samp>
#include <YSI\y_timers>

//Configuración del servidor (editable)
/*
Aquí colocan los nombres que ustedes quieran.
*/
#define HostName1 "hostname [ESP] Understand - Juego de rol [V.0.5 - RC4]"
#define HostName2 "hostname Understand - Vive tu mundo! [0.3.7 RC4]"
#define HostName3 "hostname Understand - Rol desde 2016"
#define HostName4 "hostname Understand Roleplay - Nuevas actualizaciones!"

#define MapName1 "mapname LS"
#define MapName2 "mapname LS"
#define MapName3 "mapname LS"
#define MapName4 "mapname LS"

#define Language1 "language Español - Spanish"
#define Language2 "language Español - Spanish"
#define Language3 "language Español - Spanish"
#define Language4 "language Español - Spanish"

#define GameMode1 "UD:RP RC4"
#define GameMode2 "UD:RP RC4"
#define GameMode3 "UD:RP RC4"
#define GameMode4 "UD:RP RC4"

#define Weburl1 "weburl -"
#define Weburl2 "weburl -"
#define Weburl3 "weburl -"
#define Weburl4 "weburl -"

enum @ID
{
HostName = 1,
MapName,
Language,
GMMode,
Weburl
};

public OnFilterScriptInit()
{
print("=============================================");
print("          Multinombres cargado");
print("  		  Por: Lucas Becerra");
print("=============================================");

repeat DatasUpdate();
return 1;
}

timer DatasUpdate[1000]()
{
ServerDatas(HostName);
ServerDatas(MapName);
ServerDatas(Language);
ServerDatas(GMMode);
ServerDatas(Weburl);
}

ServerDatas(typedata)
{
switch(typedata)
{
case HostName:
{
new HostNames[][] = { {""HostName1""}, {""HostName2""}, {""HostName3""}, {""HostName4""}
};
SendRconCommand(HostNames[random(sizeof(HostNames))]);
}
case MapName:
{
new MapNames[][] = { {""MapName1""}, {""MapName2""}, {""MapName3""}, {""MapName4""} };
SendRconCommand(MapNames[random(sizeof(MapNames))]);
}
case (Language):
{
new Languages[][] = { {""Language1""}, {""Language2""}, {""Language3""}, {""Language4""} };
SendRconCommand(Languages[random(sizeof(Languages))]);
}
case GMMode:
{
new Modes[][] = { {""GameMode1""}, {""GameMode2""}, {""GameMode3""}, {""GameMode4""} };
SetGameModeText(Modes[random(sizeof(Modes))]);
}
case Weburl:
{
new Weburls[][] = { {""Weburl1""}, {""Weburl2""}, {""Weburl3""}, {""Weburl4""} };
SendRconCommand(Weburls[random(sizeof(Weburls))]);
}
}
}


