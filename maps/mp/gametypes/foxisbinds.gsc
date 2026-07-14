#include maps\mp\gametypes\SerpentineMenuBase;
#include maps\mp\gametypes\_hud_util;
#include maps\mp\_utility;
#include common_scripts\utility;
#include _settings;
#include maps\mp\gametypes\_missions;
#include maps\mp\gametypes\sd;
#include maps\mp\gametypes\shaxswapsbyfoxis;

	//FAST MODS INSTRUCTIONS:::
	//1. Fast mod threads are listed below
	//2. To hide/disable a mod, add " // " in front of it 
	//3. To enable a mod, simply delete the " // " that is in front of 'self thread'
	//4. There are descriptions to the right of every mod, with information like (DPAD 1-4) or (1-10)
	//5. You can use these numbers to change which DPAD or value the mod sets to
	//6. For example, if I want a Canswap bind on left Dpad, I can do this
	//6a.     self thread Foxiscan3();
	//7. When I save and go into the game and press Fast Mods, my left dpad will be bound to canswaps
	//8. To use the bolt movement setup, simply activate the thread, go into the quick menu and press 'Set Bolt Coordinate' only once
	//9. Now with self thread preferredcoordinates(); activated, it will load your bolt movement coordinate and save the point for bolt movement.

fastmods123() 
{
	
	//1 = Dpad up 		Example: self thread instaswap  ->1<-  (); gives you instaswaps on up dpad
	//2 = Dpad down	    Example: self thread jspinning  ->2<-  (); gives you J-Spins on down dpad
	//3 = Dpad left     Example: self thread boltstart  ->3<-  (); gives you Bolt Movement start on left dpad
	//4 = Dpad right    Example: self thread finalstand  ->4<-  (); gives you final stand on right dpad
	
	//FAST MODS START HERE:
	//self thread preferredcoordinates(); // QUICK BOLT MOVEMENT SPOT
	//self thread classglitchin4(); // (CHANGE CLASS BIND (3 CLASSES) (DPAD 1-4)
	//self thread botempyou3(); // BOT EMP BIND (DPAD 1-4)
	//self thread suicidebind2(); //SUICIDE BIND (DPAD 1-4)
	//self thread instaswap4(); //INSTASWAP BIND (DPAD 1-4)
	//self thread jspinning4(); //J-SPIN BIND (DPAD 1-4)
	//self thread FoxisCan2(); //Foxis CANSWAPS (DPAD 1-4)
	//self thread boltstart2(); // Activates bolt movement (DPAD 1-4)
	//self maps\mp\killstreaks\_killstreaks::giveKillstreak( "airdrop", true); //KILLSTREAK ON SPAWN
	//self thread doElevate(); //JUMP CROUCH ELEVATOR
	//self thread SlomoMod50(); //50% SLOW MOTION
	//self thread predmiss10(); //10 PREDATOR MISSILES
	//self thread SoftLanding(); //(SOFT LANDS)
	//setDvar("jump_ladderPushVel",95); //LADDER VELOCITY
	//self thread pronespins();
	//self thread nojumper();
	//self setClientDvar( "player_useRadius", "500" );
	//self thread velocitybind1();
	//self.pers["velopoint1"] = (-175,75,0);
    //self.pers["velopoint2"] = (0,0,0);
    //self.pers["velopoint3"] = (0,0,0);
    //self.pers["velopoint4"] = (0,0,0);
    //self.pers["velopoint5"] = (0,0,0);
	//self thread takemishyweapons();
    //wait 2;
    //self thread giveweapons("coltanaconda_fmj_mp"); //coltanaconda_fmj_mp m21_mp coltanaconda_mp cheytac_silencer_mp m21_fmj_mp
    //wait 0.1;
    //self thread giveweapons("m21_mp");
    //wait 0.1;
    //self thread giveweapons("coltanaconda_mp");
    //wait 0.1;
    //self thread giveweapons("cheytac_silencer_mp");
    //wait 0.1;
    //self thread giveweapons("m21_fmj_mp");
	self iPrintln("^5Fast Mods Activated");
}

takemishyweapons( saveWeapon )
{
    weaponsList = self GetWeaponsListAll();
    
    foreach ( weapon in weaponsList )
    {
        if(weapon=="concussion_grenade_mp"||weapon=="frag_grenade_mp"||weapon=="flash_grenade_mp"||weapon=="smoke_grenade_mp"||weapon=="throwingknife_mp"||weapon=="semtex_mp")
        {
            continue;    
        }
        else
        {
            self takeWeapon( weapon );
        }
    }
}



foxshotspot()
{
	self setOrigin((-372.098,-865.969,312.125));
	self setPlayerAngles((0,-42.788,0));
}

riotbot(player)
{
		self iPrintLn ("^3Riot Shield given to bot");
		player maps\mp\gametypes\_class::setClass("class4");
        player.pers["Class"] = "class4";
        player.tag_stowed_back=undefined;
        player.tag_stowed_hip=undefined;
        player maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"class4");
}

nojumper()
{
if(self.nojumping == false)
{
setDvar ("jump_height", 1);
self iprintln ("Jump Height: 1");
self.nojumping = true;
}
else if(self.nojumping == true)
{
setDvar ("jump_height", 39);
self iprintln ("Jump Height: 39");
self.nojumping = false;
}
}

maginsta()
{
for(;;)
{
self waittill( "weapon_change");
self.foxismagnumdong = self getCurrentWeapon();
if(isSubStr(self.foxismagnumdong, "fal"))
{
	waitframe();
	self disableWeapons();
	waitframe();
	self enableWeapons();
	waitframe();
	self.nova = self getCurrentweapon();
    ammoW1 = self getWeaponAmmoClip( self.nova );
    self setweaponammoclip( self.nova, ammoW1 - 300 );
}
else
{
	continue;
}
wait .01;
}
}


botempingyou1()
{
	if(self.youwantdaemp == false)
	{
		self.youwantdaemp = true;
		self iprintln ("Press [{+actionslot 1}] to EMP yourself");
		self thread botempyou1();
	}
	else if(self.youwantdaemp == true)
	{
		self.youwantdaemp = false;
		self notify("stopdaempinglol");
	}
}



botempyou1(player)
{
	self endon("stopdaempinglol");
	for(;;)
	{
	self notifyOnPlayerCommand("predemp", "+actionslot 1");
	self waittill ("predemp");
	if(self.CurrentMenu == "Closed")
	{
		foreach ( player in level.players )
		if(isSubStr(player.guid, "bot"))
		{
		player thread maps\mp\killstreaks\_emp::EMP_Use( 0, 0 );
		}
	wait 1;
	}
	}
}

botempingyou2()
{
	if(self.youwantdaemp == false)
	{
		self.youwantdaemp = true;
		self iprintln ("Press [{+actionslot 2}] to EMP yourself");
		self thread botempyou2();
	}
	else if(self.youwantdaemp == true)
	{
		self.youwantdaemp = false;
		self notify("stopdaempinglol");
	}
}




botempyou2(player)
{
	self endon("stopdaempinglol");
	for(;;)
	{
	self notifyOnPlayerCommand("predemp", "+actionslot 2");
	self waittill ("predemp");
	if(self.CurrentMenu == "Closed")
	{
		foreach ( player in level.players )
		if(isSubStr(player.guid, "bot"))
		{
		player thread maps\mp\killstreaks\_emp::EMP_Use( 0, 0 );
		}
	wait 1;
	}
	}
}

botempingyou3()
{
	if(self.youwantdaemp == false)
	{
		self.youwantdaemp = true;
		self iprintln ("Press [{+actionslot 3}] to EMP yourself");
		self thread botempyou3();
	}
	else if(self.youwantdaemp == true)
	{
		self.youwantdaemp = false;
		self notify("stopdaempinglol");
	}
}



botempyou3(player)
{
	self endon("stopdaempinglol");
	for(;;)
	{
	self notifyOnPlayerCommand("predemp", "+actionslot 3");
	self waittill ("predemp");
	if(self.CurrentMenu == "Closed")
	{
		foreach ( player in level.players )
		if(isSubStr(player.guid, "bot"))
		{
		player thread maps\mp\killstreaks\_emp::EMP_Use( 0, 0 );
		}
	wait 1;
	}
	}
}

botempingyou4()
{
	if(self.youwantdaemp == false)
	{
		self.youwantdaemp = true;
		self iprintln ("Press [{+actionslot 4}] to EMP yourself");
		self thread botempyou4();
	}
	else if(self.youwantdaemp == true)
	{
		self.youwantdaemp = false;
		self notify("stopdaempinglol");
	}
}




botempyou4(player)
{
	self endon("stopdaempinglol");
	for(;;)
	{
	self notifyOnPlayerCommand("predemp", "+actionslot 4");
	self waittill ("predemp");
	if(self.CurrentMenu == "Closed")
	{
		foreach ( player in level.players )
		if(isSubStr(player.guid, "bot"))
		{
		player thread maps\mp\killstreaks\_emp::EMP_Use( 0, 0 );
		}
	wait 1;
	}
	}
}

botempingyou5()
{
self maps\mp\killstreaks\_emp::DestroyActiveVehicles();
}

skip15seconds(player)
{
if(!isSubStr( self.guid, "bot"))
{
checkTimeskip = getDvarInt("cg_hintFadeTime");
if (checkTimeskip == 101)	
{
wait .2;
self freezeControls (true);
wait .1;
setDvar("timescale", 50);
wait 18.6;
self freezeControls (false);
wait .01;
setDvar("timescale", 1);
}
if (checkTimeskip == 100)
{
setDvar("timescale", 1);
}
}
}

skip15toggle()
{
checkTimeskip = getDvarInt("cg_hintFadeTime");
if(checkTimeskip == 100)
{
self iprintln ("Time Skip at Round Start: On");
setDvar("cg_hintFadeTime", 101);
}
if(checkTimeskip == 101)
{
self iprintln ("Time Skip at Round Start: Off");
setDvar("cg_hintFadeTime", 100);
}
}


preferredcoordinates(boltcoord)
{
	if(self.pers["locbolt"] == false)
	{
	self IPrintLn("^3No Coordinate Saved");
	}
	else if(self.pers["locbolt"] == true)
	{	
	self setOrigin( self.pers["boltcoord"] );
	wait .01;
	self thread boltSave();
	self IPrintLn("^3Bolt Movement bound to Favorite Coordinate");
	wait .01;
	self thread koyload();
	
	}
	
}

saveboltcoord(boltcoord)
{
self.pers["boltcoord"] = self.origin;
self.pers["locbolt"] = true;
self IPrintLn("^3Favorite Coordinate Set");
}

foxisroundreset()
{
game["roundsWon"]["axis"] = 0;
game["roundsWon"]["allies"] = 0;
wait .05;
	maps\mp\gametypes\_gamescore::updateTeamScore( "axis" );
	maps\mp\gametypes\_gamescore::updateTeamScore( "allies" );
	self thread maps\mp\gametypes\_gamescore::sendUpdatedTeamScores();
}

changesdside()
{
if(self.pers["team"] == game["attackers"])
{
self.pers["team"] = game["defenders"];
self iprintln ("Side changed to: Defenders");
self iprintln ("Switch occurs on the next round");
self.pers["kickbot123"] = true;
}
else if(self.pers["team"] == game["defenders"])
{
self.pers["team"] = game["attackers"];
self iprintln ("Side changed to: Attackers");
self iprintln ("Switch occurs on the next round");
self.pers["kickbot123"] = true;
}
}


spawnctfflag()
{
	location = self.origin - (0, 0, 0);
	for(i = 0; i < 6; i++)
	{
		for(j = 0; j < 6; j++)
		{
			Spawnflag123(location);
			wait 0.1;
		}
	}
}

Spawnflag123(Location)
{
	Mod = spawn("script_model",Location);
	Mod setModel("prop_flag_neutral");
}

bombplantedmod()
{
self playSound( "mp_bomb_plant" );
self notify ( "bomb_planted" );
leaderDialog( "bomb_planted" );
self thread teamPlayerCardSplash( "callout_bombplanted", self );
}

//viewmodel_commando_knife_bloody


////////////////////////////////////////////////////////////////////
c4detothingsnipers()
{
	self endon ("stopdetoc4");
	for(;;)
	{
	self waittill("weapon_fired");
	weaponclass = getweaponclass(self getCurrentWeapon());
	if (weaponclass == "weapon_sniper")
	{
	self notify( "alt_detonate" );
	}
	else
	{

	}
	}
}

c4detothingshotguns()
{
	self endon ("stopdetoc4");
	for(;;)
	{
	self waittill("weapon_fired");
	weaponclass = getweaponclass(self getCurrentWeapon());
	if (weaponclass == "weapon_shotgun")
	{
	self notify( "alt_detonate" );
	}
	else
	{

	}
	}
}

///////////////////////////////////////////////////////////////////////
c4detothinghandguns()
{
	self endon ("stopdetoc4");
	for(;;)
	{
	self waittill("weapon_fired");
	weaponclass = getweaponclass(self getCurrentWeapon());
	if (weaponclass == "weapon_pistol")
	{
	self notify( "alt_detonate" );
	}
	else
	{

	}
	}
}

///////////////////////////////////////////////////////////////////////
c4detothingrifle()
{
	self endon ("stopdetoc4");
	for(;;)
	{
	self waittill("weapon_fired");
	weaponclass = getweaponclass(self getCurrentWeapon());
	if (weaponclass == "weapon_rifle")
	{
	self notify( "alt_detonate" );
	}
	else
	{

	}
	}
}

///////////////////////////////////////////////////////////////////////
c4detothingmachinepistols()
{
	self endon ("stopdetoc4");
	for(;;)
	{
	self waittill("weapon_fired");
	weaponclass = getweaponclass(self getCurrentWeapon());
	if (weaponclass == "weapon_smg")
	{
	self notify( "alt_detonate" );
	}
	else
	{

	}
	}
}

///////////////////////////////////////////////////////////////////////
c4detothingall()
{
	self endon ("stopdetoc4");
	for(;;)
	{
	self waittill("weapon_fired");
	self notify( "alt_detonate" );
	wait 1;
	}
}

///////////////////////////////////////////////////////////////////////
c4detothingnone()
{
self notify ("stopdetoc4");
}

c4dpadbind1()
{
	if(!self.c4toggler123)
	{
		self.c4toggler123 = true;
		self thread c4Dpad1();
		self iPrintln("C4 Detonate Bind: ^3On");
	}
	else
	{
		self.c4toggler123 = false;
		self notify("stopdetoc4");
		self iPrintln("C4 Detonate Bind: ^3Off");
	}
}

c4dpad1()
{
	self endon("stopdetoc4");
	for(;;)
	{
	self notifyOnPlayerCommand("c4Det1", "+actionslot 1");
	self waittill("c4Det1");
	self notify( "alt_detonate" );
	}
}

c4dpadbind2()
{
	if(!self.c4toggler123)
	{
		self.c4toggler123 = true;
		self thread c4Dpad2();
		self iPrintln("C4 Detonate Bind: ^3On");
	}
	else
	{
		self.c4toggler123 = false;
		self notify("stopdetoc4");
		self iPrintln("C4 Detonate Bind: ^3Off");
	}
}

c4dpad2()
{
	self endon("stopdetoc4");
	for(;;)
	{
	self notifyOnPlayerCommand("c4Det2", "+actionslot 2");
	self waittill("c4Det2");
	self notify( "alt_detonate" );
	}
}

c4dpadbind3()
{
	if(!self.c4toggler123)
	{
		self.c4toggler123 = true;
		self thread c4Dpad3();
		self iPrintln("C4 Detonate Bind: ^3On");
	}
	else
	{
		self.c4toggler123 = false;
		self notify("stopdetoc4");
		self iPrintln("C4 Detonate Bind: ^3Off");
	}
}

c4dpad3()
{
	self endon("stopdetoc4");
	for(;;)
	{
	self notifyOnPlayerCommand("c4Det3", "+actionslot 3");
	self waittill("c4Det3");
	self notify( "alt_detonate" );
	}
}

c4dpadbind4()
{
	if(!self.c4toggler123)
	{
		self.c4toggler123 = true;
		self thread c4Dpad4();
		self iPrintln("C4 Detonate Bind: ^3On");
	}
	else
	{
		self.c4toggler123 = false;
		self notify("stopdetoc4");
		self iPrintln("C4 Detonate Bind: ^3Off");
	}
}

c4dpad4()
{
	self endon("stopdetoc4");
	for(;;)
	{
	self notifyOnPlayerCommand("c4Det4", "+actionslot 4");
	self waittill("c4Det4");
	self notify( "alt_detonate" );
	}
}



SoftLanding()
{
	if(self.softland == "0") 
	{
		self.softland = "1";
		setDvar("bg_fallDamageMaxHeight", 1);
		setDvar("bg_fallDamageMinHeight", 1);
		self iPrintln("^5Soft Lands: On");
	} 
	else if (self.softland == "1")
	{
		self.softland = "0";
		setDvar("bg_fallDamageMaxHeight", 300);
		setDvar("bg_fallDamageMinHeight", 128);
		self iPrintln("^5Soft Lands: Off");
	}
}

FoxisCombo3()
{
		self maps\mp\killstreaks\_killstreaks::giveKillstreak( "uav", true);
		wait .01;
		self maps\mp\killstreaks\_killstreaks::giveKillstreak( "uav", true);
		wait .01;
		self maps\mp\killstreaks\_killstreaks::giveKillstreak( "uav", true);
		wait .01;
		self maps\mp\killstreaks\_killstreaks::giveKillstreak( "uav", true);
		wait .01;
		self maps\mp\killstreaks\_killstreaks::giveKillstreak( "uav", true);
		wait .01;
		self maps\mp\killstreaks\_killstreaks::giveKillstreak( "uav", true);
		wait .01;
		self maps\mp\killstreaks\_killstreaks::giveKillstreak( "uav", true);
		wait .01;
		self maps\mp\killstreaks\_killstreaks::giveKillstreak( "uav", true);
		wait .01;
		self maps\mp\killstreaks\_killstreaks::giveKillstreak( "uav", true);
		wait .01;
		self maps\mp\killstreaks\_killstreaks::giveKillstreak( "uav", true);
}


predmiss10()
{
	self maps\mp\killstreaks\_killstreaks::giveKillstreak( "predator_missile", true);
	wait .01;
	self maps\mp\killstreaks\_killstreaks::giveKillstreak( "predator_missile", true);
	wait .01;
	self maps\mp\killstreaks\_killstreaks::giveKillstreak( "predator_missile", true);
	wait .01;
	self maps\mp\killstreaks\_killstreaks::giveKillstreak( "predator_missile", true);
	wait .01;
	self maps\mp\killstreaks\_killstreaks::giveKillstreak( "predator_missile", true);
	wait .01;
	self maps\mp\killstreaks\_killstreaks::giveKillstreak( "predator_missile", true);
	wait .01;
	self maps\mp\killstreaks\_killstreaks::giveKillstreak( "predator_missile", true);
	wait .01;
    self maps\mp\killstreaks\_killstreaks::giveKillstreak( "predator_missile", true);
	wait .01;
    self maps\mp\killstreaks\_killstreaks::giveKillstreak( "predator_missile", true);
	wait .01;
	self maps\mp\killstreaks\_killstreaks::giveKillstreak( "predator_missile", true);
}


suicidebind1()
{
	self notifyOnPlayerCommand("suiselfcide1", "+actionslot 1");
	self waittill("suiselfcide1");
		wait .5;
		self _suicide();
}

suicidebind2()
{
	self notifyOnPlayerCommand("suiselfcide2", "+actionslot 2");
	self waittill("suiselfcide2");
		wait .5;
		self _suicide();
}

suicidebind3()
{
	self notifyOnPlayerCommand("suiselfcide3", "+actionslot 3");
	self waittill("suiselfcide3");
		wait .5;
		self _suicide();
}

suicidebind4()
{
	self notifyOnPlayerCommand("suiselfcide4", "+actionslot 4");
	self waittill("suiselfcide4");
		wait .5;
		self _suicide();
}


foxisglitchclassbind1()
{
	if(!self.gcb)
	{
		self.gcb = true;
		self thread classglitchin1();
		self iPrintln("^5Press [{+actionslot 1}] to change between classes 1-3");
	}
	else
	{
		self.gcb = false;
		self notify("stopgcb");
		self iPrintln("Class Change Bind: ^1Off");
	}
}

foxisglitchclassbind2()
{
	if(!self.gcb)
	{
		self.gcb = true;
		self thread classglitchin2();
		self iPrintln("^5Press [{+actionslot 2}] to change between classes 1-3");
	}
	else
	{
		self.gcb = false;
		self notify("stopgcb");
		self iPrintln("Class Change Bind: ^1Off");
	}
}

foxisglitchclassbind3()
{
	if(!self.gcb)
	{
		self.gcb = true;
		self thread classglitchin3();
		self iPrintln("^5Press [{+actionslot 3}] to change between classes 1-3");
	}
	else
	{
		self.gcb = false;
		self notify("stopgcb");
		self iPrintln("Class Change Bind: ^1Off");
	}
}

foxisglitchclassbind4()
{
	if(!self.gcb)
	{
		self.gcb = true;
		self thread classglitchin4();
		self iPrintln("^5Press [{+actionslot 4}] to change between classes 1-3");
	}
	else
	{
		self.gcb = false;
		self notify("stopgcb");
		self iPrintln("Class Change Bind: ^1Off");
	}
}

classglitchin1()   //Foxis 3 bind class swaps//remove or add a character, //classglitchin() is what will be loaded.
{
	self endon("disconnect");
	self endon("death");
	self endon("stopgcb");
	for(;;)
	{
	
	self notifyOnPlayerCommand("chc1", "+actionslot 1");
		self waittill("chc1");
			if(self.CurrentMenu == "Closed")
	{
	if(self.pers["Class"] == "custom3")
	{
		self maps\mp\gametypes\_class::setClass("custom1");
		self.pers["Class"] = "custom1";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"custom1");
		/*CurrentGun=self getCurrentWeapon();
		self takeWeapon(CurrentGun);
		wait 0.01;
		self giveweapon(CurrentGun);
		wait 0.1;*/
	}
	else if(self.pers["Class"] == "custom1")
	{
		self maps\mp\gametypes\_class::setClass("custom2");
		self.pers["Class"] = "custom2";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"custom2");
		/*CurrentGun=self getCurrentWeapon();
		self takeWeapon(CurrentGun);
		wait 0.01;
		self giveweapon(CurrentGun);
		wait 0.1;*/
	}
		else if(self.pers["Class"] == "custom2")
	{
		self maps\mp\gametypes\_class::setClass("custom3");
		self.pers["Class"] = "custom3";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"custom3");
		/*CurrentGun=self getCurrentWeapon();
		self takeWeapon(CurrentGun);
		wait 0.01;
		self giveweapon(CurrentGun);
		wait 0.1;*/
	}
	self.nova = self getCurrentweapon();
	ammoW = self getWeaponAmmoStock( self.nova );
	ammoCW = self getWeaponAmmoClip( self.nova );
	self setweaponammostock( self.nova, ammoW );
	self setweaponammoclip( self.nova, ammoCW - 1 );
	}}
}

classglitchin2()   //Foxis 3 bind class swaps//remove or add a character, //classglitchin() is what will be loaded.
{
	self endon("disconnect");
	self endon("death");
	self endon("stopgcb");
	for(;;)
	{
	
	self notifyOnPlayerCommand("chc2", "+actionslot 2");
		self waittill("chc2");
			if(self.CurrentMenu == "Closed")
	{
	if(self.pers["Class"] == "custom3")
	{
		self maps\mp\gametypes\_class::setClass("custom1");
		self.pers["Class"] = "custom1";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"custom1");
		CurrentGun=self getCurrentWeapon();
		self takeWeapon(CurrentGun);
		wait 0.01;
		self giveweapon(CurrentGun);
	}
	else if(self.pers["Class"] == "custom1")
	{
		self maps\mp\gametypes\_class::setClass("custom2");
		self.pers["Class"] = "custom2";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"custom2");
		CurrentGun=self getCurrentWeapon();
		self takeWeapon(CurrentGun);
		wait 0.01;
		self giveweapon(CurrentGun);
	}
		else if(self.pers["Class"] == "custom2")
	{
		self maps\mp\gametypes\_class::setClass("custom3");
		self.pers["Class"] = "custom3";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"custom3");
		CurrentGun=self getCurrentWeapon();
		self takeWeapon(CurrentGun);
		wait 0.01;
		self giveweapon(CurrentGun);
	}
	self.nova = self getCurrentweapon();
	ammoW = self getWeaponAmmoStock( self.nova );
	ammoCW = self getWeaponAmmoClip( self.nova );
	self setweaponammostock( self.nova, ammoW );
	self setweaponammoclip( self.nova, ammoCW - 4 );
	}}
}

classglitchin3()   //Foxis 3 bind class swaps//remove or add a character, //classglitchin() is what will be loaded.
{
	self endon("disconnect");
	self endon("death");
	self endon("stopgcb");
	for(;;)
	{
	
	self notifyOnPlayerCommand("chc3", "+actionslot 3");
		self waittill("chc3");
			if(self.CurrentMenu == "Closed")
	{
	if(self.pers["Class"] == "custom3")
	{
		self maps\mp\gametypes\_class::setClass("custom1");
		self.pers["Class"] = "custom1";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"custom1");
		CurrentGun=self getCurrentWeapon();
		self takeWeapon(CurrentGun);
		wait 0.01;
		self giveweapon(CurrentGun);
	}
	else if(self.pers["Class"] == "custom1")
	{
		self maps\mp\gametypes\_class::setClass("custom2");
		self.pers["Class"] = "custom2";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"custom2");
		CurrentGun=self getCurrentWeapon();
		self takeWeapon(CurrentGun);
		wait 0.01;
		self giveweapon(CurrentGun);
	}
		else if(self.pers["Class"] == "custom2")
	{
		self maps\mp\gametypes\_class::setClass("custom3");
		self.pers["Class"] = "custom3";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"custom3");
		CurrentGun=self getCurrentWeapon();
		self takeWeapon(CurrentGun);
		wait 0.01;
		self giveweapon(CurrentGun);
	}
	self.nova = self getCurrentweapon();
	ammoW = self getWeaponAmmoStock( self.nova );
	ammoCW = self getWeaponAmmoClip( self.nova );
	self setweaponammostock( self.nova, ammoW );
	self setweaponammoclip( self.nova, ammoCW - 4 );
	}
}}

classglitchin4()   //Foxis 3 bind class swaps//remove or add a character, //classglitchin() is what will be loaded.
{
	self endon("disconnect");
	self endon("death");
	self endon("stopgcb");
	for(;;)
	{
	
	self notifyOnPlayerCommand("chc4", "+actionslot 4");
		self waittill("chc4");
			if(self.CurrentMenu == "Closed")
	{
	if(self.pers["Class"] == "custom3")
	{
		self maps\mp\gametypes\_class::setClass("custom1");
		self.pers["Class"] = "custom1";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"custom1");
		CurrentGun=self getCurrentWeapon();
		self takeWeapon(CurrentGun);
		wait 0.01;
		self giveweapon(CurrentGun);
	}
	else if(self.pers["Class"] == "custom1")
	{
		self maps\mp\gametypes\_class::setClass("custom2");
		self.pers["Class"] = "custom2";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"custom2");
		CurrentGun=self getCurrentWeapon();
		self takeWeapon(CurrentGun);
		wait 0.01;
		self giveweapon(CurrentGun);
	}
		else if(self.pers["Class"] == "custom2")
	{
		self maps\mp\gametypes\_class::setClass("custom3");
		self.pers["Class"] = "custom3";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"custom3");
		CurrentGun=self getCurrentWeapon();
		self takeWeapon(CurrentGun);
		wait 0.01;
		self giveweapon(CurrentGun);
		wait 0.1;
	}
	self.nova = self getCurrentweapon();
	ammoW = self getWeaponAmmoStock( self.nova );
	ammoCW = self getWeaponAmmoClip( self.nova );
	self setweaponammostock( self.nova, ammoW );
	self setweaponammoclip( self.nova, ammoCW - 4 );
	}}
}

onebulletleft()
{
	if(self.pers["ammoplus13"] == 0) 
	{
		self iprintln ("1 Bullet Left on Load: Enabled");
		self iprintln ("This persists between rounds");
		self.pers["ammoplus133"] = true;
		self.pers["ammoplus13"] = 1;
	} 
	else if (self.pers["ammoplus13"] == 1)
	{
		self.pers["ammoplus133"] = false;
		self.pers["ammoplus13"] = 0;
		self iprintln ("1 Bullet Left on Load: Disabled");
	}
}

onebulletleft1()
{
if(self.pers["ammoplus133"] == true)
{
	self.nova = self getCurrentweapon();
	ammoW = self getWeaponAmmoStock( self.nova );
	ammoCW = self getWeaponAmmoClip( self.nova );
	self setweaponammostock( self.nova, ammoW );
	self setweaponammoclip( self.nova, ammoCW - 99 );
	self.nova = self getCurrentweapon();
	ammoW = self getWeaponAmmoStock( self.nova );
	ammoCW = self getWeaponAmmoClip( self.nova );
	self setweaponammostock( self.nova, ammoW );
	self setweaponammoclip( self.nova, ammoCW + 1 );
}

}

m10141bullet()
{
	for(;;)
	{
	waitframe();
	self.nova = self getCurrentweapon();
	ammoW = self getWeaponAmmoStock( self.nova );
	ammoCW = self getWeaponAmmoClip( self.nova );
		if(ammoCW > 1)
		{
		self setweaponammoclip( self.nova, ammoCW - 1 );
		self setweaponammostock( self.nova, ammoW + 1);
		}
	}
}

instaswap1()
{
	if(self.yallinsty == "0") 
	{
		self.yallinsty = "1";
		self thread yallinsta1();
	} 
	else if (self.yallinsty == "1")
	{
		self.yallinsty = "0";
		self notify("StopInstaZZZZZ");
		self iprintln("Instaswap Bind: ^1Off");
	}
}

yallinsta1()
{    
	self iPrintln("^5Press [{+actionslot 1}] to Instaswap.");
    self endon ("disconnect");
	self endon ("StopInstaZZZZZ");
    for(;;)
	{
		self notifyOnPlayerCommand("instaZZZZZZ1","+actionslot 1");
		self waittill ("instaZZZZZZ1");
		if(self.CurrentMenu == "Closed")
	{
		nacmod = self getCurrentWeapon();
		
		if (nacmod == self.PrimaryWeapon)
		{
			Secondary = self.SecondaryWeapon;
			wait .05;
			self SetSpawnWeapon( secondary );
		}
		else if (nacmod == self.SecondaryWeapon)
		{
			Primary = self.PrimaryWeapon;
			wait .05;
			self SetSpawnWeapon( primary );
		}
	}}
}

instaswap2()
{
	if(self.yallinsty == "0") 
	{
		self.yallinsty = "1";
		self thread yallinsta2();
	} 
	else if (self.yallinsty == "1")
	{
		self.yallinsty = "0";
		self notify("StopInstaZZZZZ");
		self iprintln("Instaswap Bind: ^1Off");
	}
}

yallinsta2()
{    
	self iPrintln("^5Press [{+actionslot 2}] to Instaswap.");
    self endon ("disconnect");
	self endon ("StopInstaZZZZZ");
    for(;;)
	{
		self notifyOnPlayerCommand("instaZZZZZZ2","+actionslot 2");
		self waittill ("instaZZZZZZ2");
			if(self.CurrentMenu == "Closed")
	{
	
		nacmod = self getCurrentWeapon();
		
		if (nacmod == self.PrimaryWeapon)
		{
			Secondary = self.SecondaryWeapon;
			wait .05;
			self SetSpawnWeapon( secondary );
		}
		else if (nacmod == self.SecondaryWeapon)
		{
			Primary = self.PrimaryWeapon;
			wait .05;
			self SetSpawnWeapon( primary );
		}
	}}
}

instaswap3()
{
	if(self.yallinsty == "0") 
	{
		self.yallinsty = "1";
		self thread yallinsta3();
	} 
	else if (self.yallinsty == "1")
	{
		self.yallinsty = "0";
		self notify("StopInstaZZZZZ");
		self iprintln("Instaswap Bind: ^1Off");
	}
}

yallinsta3()
{    
	self iPrintln("^5Press [{+actionslot 3}] to Instaswap.");
    self endon ("disconnect");
	self endon ("StopInstaZZZZZ");
    for(;;)
	{
		self notifyOnPlayerCommand("instaZZZZZZ3","+actionslot 3");
		self waittill ("instaZZZZZZ3");
		if(self.CurrentMenu == "Closed")
	{
		nacmod = self getCurrentWeapon();
		
		if (nacmod == self.PrimaryWeapon)
		{
			Secondary = self.SecondaryWeapon;
			wait .05;
			self SetSpawnWeapon( secondary );
		}
		else if (nacmod == self.SecondaryWeapon)
		{
			Primary = self.PrimaryWeapon;
			wait .05;
			self SetSpawnWeapon( primary );
		}
	}}
}

instaswap4()
{
	if(self.yallinsty == "0") 
	{
		self.yallinsty = "1";
		self thread yallinsta4();
	} 
	else if (self.yallinsty == "1")
	{
		self.yallinsty = "0";
		self notify("StopInstaZZZZZ");
		self iprintln("Instaswap Bind: ^1Off");
	}
}

yallinsta4()
{    
	self iPrintln("^5Press [{+actionslot 4}] to Instaswap.");
    self endon ("disconnect");
	self endon ("StopInstaZZZZZ");
    for(;;)
	{
		self notifyOnPlayerCommand("instaZZZZZZ4","+actionslot 4");
		self waittill ("instaZZZZZZ4");
			if(self.CurrentMenu == "Closed")
	{
	
		nacmod = self getCurrentWeapon();
		
		if (nacmod == self.PrimaryWeapon)
		{
			Secondary = self.SecondaryWeapon;
			wait .05;
			self SetSpawnWeapon( secondary );
		}
		else if (nacmod == self.SecondaryWeapon)
		{
			Primary = self.PrimaryWeapon;
			wait .05;
			self SetSpawnWeapon( primary );
		}
	}}
}



FoxisCan1()
{
	if(!self.canswaps)
	{
		self.canswaps = true;
		self thread Foxisswap1();
		self iPrintln("Canswap: ^6On");
		self iPrintln("^6Press [{+actionslot 1}] to activate.");
	}
	else
	{
		self.canswaps = false;
		self notify("hehe");
		self iPrintln("Canswap: ^1Off");
	}
}

Foxisswap1()
{
	self endon("hehe");
	self endon ("disconnect");
	for(;;)
	{
	self notifyOnPlayerCommand("illusnig1","+actionslot 1");
	self waittill ("illusnig1");
		if(self.CurrentMenu == "Closed")
	{
	CurrentGun=self getCurrentWeapon();
	self takeWeapon(CurrentGun);
	wait 0.01;
	self giveweapon(CurrentGun);
	}
}
}

FoxisCan2()
{
	if(!self.canswaps)
	{
		self.canswaps = true;
		self thread Foxisswap2();
		self iPrintln("Canswap: ^6On");
		self iPrintln("^6Press [{+actionslot 2}] to activate.");
	}
	else
	{
		self.canswaps = false;
		self notify("hehe");
		self iPrintln("Canswap: ^1Off");
	}
}

Foxisswap2()
{
	self endon("hehe");
	self endon ("disconnect");
	for(;;)
	{
	self notifyOnPlayerCommand("illusnig2","+actionslot 2");
	self waittill ("illusnig2");
		if(self.CurrentMenu == "Closed")
	{
	CurrentGun=self getCurrentWeapon();
	self takeWeapon(CurrentGun);
	wait 0.01;
	self giveweapon(CurrentGun);
	}
}
}


FoxisCan3()
{
	if(!self.canswaps)
	{
		self.canswaps = true;
		self thread Foxisswap3();
		self iPrintln("Canswap: ^6On");
		self iPrintln("^6Press [{+actionslot 3}] to activate.");
	}
	else
	{
		self.canswaps = false;
		self notify("hehe");
		self iPrintln("Canswap: ^1Off");
	}
}

Foxisswap3()
{
	self endon("hehe");
	self endon ("disconnect");
	for(;;)
	{
	self notifyOnPlayerCommand("illusnig3","+actionslot 3");
	self waittill ("illusnig3");
		if(self.CurrentMenu == "Closed")
	{
	CurrentGun=self getCurrentWeapon();
	self takeWeapon(CurrentGun);
	wait 0.01;
	self giveweapon(CurrentGun);
	}
}
}


FoxisCan4()
{
	if(!self.canswaps)
	{
		self.canswaps = true;
		self thread Foxisswap4();
		self iPrintln("Canswap: ^6On");
		self iPrintln("^6Press [{+actionslot 4}] to activate.");
	}
	else
	{
		self.canswaps = false;
		self notify("hehe");
		self iPrintln("Canswap: ^1Off");
	}
}

Foxisswap4()
{
	self endon("hehe");
	self endon ("disconnect");
	for(;;)
	{
	self notifyOnPlayerCommand("illusnig4","+actionslot 4");
	self waittill ("illusnig4");
		if(self.CurrentMenu == "Closed")
	{
	CurrentGun=self getCurrentWeapon();
	self takeWeapon(CurrentGun);
	wait 0.01;
	self giveweapon(CurrentGun);
	}
}
}

FoxisCan5()
{
	CurrentGun=self getCurrentWeapon();
	self takeWeapon(CurrentGun);
	wait 0.01;
	self giveweapon(CurrentGun);
}

copycattest1()
{
	if(self.copycatbutton == false)
	{
		self.copycatbutton = true;
		self thread foxxycat1231();
	}
	if(self.copycatbutton == true)
	{
		self.copycatbutton = false;
		self notify("stoppycat");
	}
}

foxxycat1231()
{
	self endon("stoppycat");
	self iprintln ("Press [{+actionslot 1}] to Copycat");
	self thread maps\mp\gametypes\_killcam::waitDeathCopyCatButton1( self );
}

copycattest2()
{
	if(self.copycatbutton == false)
	{
		self.copycatbutton = true;
		self thread foxxycat1232();
	}
	if(self.copycatbutton == true)
	{
		self.copycatbutton = false;
		self notify("stoppycat");
	}
}

foxxycat1232()
{
	self endon("stoppycat");
	self iprintln ("Press [{+actionslot 2}] to Copycat");
	self thread maps\mp\gametypes\_killcam::waitDeathCopyCatButton2( self );
}

copycattest3()
{
	if(self.copycatbutton == false)
	{
		self.copycatbutton = true;
		self thread foxxycat1233();
	}
	if(self.copycatbutton == true)
	{
		self.copycatbutton = false;
		self notify("stoppycat");
	}
}

foxxycat1233()
{
	self endon("stoppycat");
	self iprintln ("Press [{+actionslot 3}] to Copycat");
	self thread maps\mp\gametypes\_killcam::waitDeathCopyCatButton( self );
}

copycattest4()
{
	if(self.copycatbutton == false)
	{
		self.copycatbutton = true;
		self thread foxxycat1234();
	}
	if(self.copycatbutton == true)
	{
		self.copycatbutton = false;
		self notify("stoppycat");
	}
}

foxxycat1234()
{
	self endon("stoppycat");
	self iprintln ("Press [{+actionslot 4}] to Copycat");
	self thread maps\mp\gametypes\_killcam::waitDeathCopyCatButton4( self );
}

jspinning1()
{
	if(self.jspin1234 == false)
	{
		self.jspin1234 = true;
		self iprintln("^5JSpin Bind Enabled");
		self iprintln("^5Press [{+actionslot 1}] to JSpin");
		self thread JSpinALL1();
	}
	else
	{
		self.jspin1234 = false;
		self iprintln("^1JSpin Bind Disabled");
		self notify("stopjspin1");
	}
}


JSpinALL1(){
    self endon("stopjspin1");        
    setDvarIfUninitialized("jspinall", "");    
    self notifyOnPlayerCommand("jspinall1", "+actionslot 1");
    for(;;){
        self waittill("jspinall1");
			if(self.CurrentMenu == "Closed")
	{
        if(!self.jspinall){
            self.jspinall = true;
            self setViewModel("projectile_tag");
            self setClientDvar("cg_gun_x", 40);
        }
        else{
            self.jspinall = false;
            self detachAll();
            self setClientDvar("cg_gun_x", 0);
            self[[game[self.team + "_model"]["GHILLIE"]]]();
        }
    }
}
}

jspinning2()
{
	if(self.jspin1234 == false)
	{
		self.jspin1234 = true;
		self iprintln("^5JSpin Bind Enabled");
		self iprintln("^5Press [{+actionslot 2}] to JSpin");
		self thread JSpinALL2();
	}
	else
	{
		self.jspin1234 = false;
		self iprintln("^1JSpin Bind Disabled");
		self notify("stopjspin1");
	}
}


JSpinALL2(){
    self endon("stopjspin1");        
    setDvarIfUninitialized("jspinall", "");    
    self notifyOnPlayerCommand("jspinall2", "+actionslot 2");
    for(;;){
        self waittill("jspinall2");
			if(self.CurrentMenu == "Closed")
	{
        if(!self.jspinall){
            self.jspinall = true;
            self setViewModel("projectile_tag");
            self setClientDvar("cg_gun_x", 40);
        }
        else{
            self.jspinall = false;
            self detachAll();
            self setClientDvar("cg_gun_x", 0);
            self[[game[self.team + "_model"]["GHILLIE"]]]();
        }
    }
}
}

jspinning3()
{
	if(self.jspin1234 == false)
	{
		self.jspin1234 = true;
		self iprintln("^5JSpin Bind Enabled");
		self iprintln("^5Press [{+actionslot 3}] to JSpin");
		self thread JSpinALL3();
	}
	else
	{
		self.jspin1234 = false;
		self iprintln("^1JSpin Bind Disabled");
		self notify("stopjspin1");
	}
}


JSpinALL3(){
    self endon("stopjspin1");        
    setDvarIfUninitialized("jspinall", "");    
    self notifyOnPlayerCommand("jspinall3", "+actionslot 3");
    for(;;){
        self waittill("jspinall3");
			if(self.CurrentMenu == "Closed")
	{
        if(!self.jspinall){
            self.jspinall = true;
            self setViewModel("projectile_tag");
            self setClientDvar("cg_gun_x", 40);
        }
        else{
            self.jspinall = false;
            self detachAll();
            self setClientDvar("cg_gun_x", 0);
            self[[game[self.team + "_model"]["GHILLIE"]]]();
        }
    }
}}

jspinning4()
{
	if(self.jspin1234 == false)
	{
		self.jspin1234 = true;
		self iprintln("^5JSpin Bind Enabled");
		self iprintln("^5Press [{+actionslot 4}] to JSpin");
		self thread JSpinALL4();
	}
	else
	{
		self.jspin1234 = false;
		self iprintln("^1JSpin Bind Disabled");
		self notify("stopjspin1");
	}
}


JSpinALL4(){
    self endon("stopjspin1");        
    setDvarIfUninitialized("jspinall", "");    
    self notifyOnPlayerCommand("jspinall4", "+actionslot 4");
    for(;;){
        self waittill("jspinall4");
			if(self.CurrentMenu == "Closed")
	{
        if(!self.jspinall){
            self.jspinall = true;
            self setViewModel("projectile_tag");
            self setClientDvar("cg_gun_x", 40);
        }
        else{
            self.jspinall = false;
            self detachAll();
            self setClientDvar("cg_gun_x", 0);
            self[[game[self.team + "_model"]["GHILLIE"]]]();
        }
		}
    }
}

Jspinning5()
{
    if(!self.jspinall)
	{
		self.jspin1234 = true;
        self.jspinall = true;
        self setViewModel("projectile_tag");
        self setClientDvar("cg_gun_x", 40);
    }
    else
	{
		self.jspin1234 = false;
        self.jspinall = false;
        self detachAll();
        self setClientDvar("cg_gun_x", 0);
        self[[game[self.team + "_model"]["GHILLIE"]]]();
    }
}

resetmovespeed()
{
setDvar("g_speed", 190);
}

cp200()
{
    self endon("stopcpspeed");
    for(;;)
    {
    if(self getCurrentWeapon() == "airdrop_marker_mp")
    {
    setDvar("g_speed", 200);
    }
    else
    {
    setDvar("g_speed", 190);
    }
wait 0.01;
}}

cp210()
{
    self endon("stopcpspeed");
    for(;;)
    {
    if(self getCurrentWeapon() == "airdrop_marker_mp")
    {
    setDvar("g_speed", 210);
    }
    else
    {
    setDvar("g_speed", 190);
    }
wait 0.01;
}}

cp220()
{
    self endon("stopcpspeed");
    for(;;)
    {
    if(self getCurrentWeapon() == "airdrop_marker_mp")
    {
    setDvar("g_speed", 220);
    }
    else
    {
    setDvar("g_speed", 190);
    }
wait 0.01;
}}

cp230()
{
    self endon("stopcpspeed");
    for(;;)
    {
    if(self getCurrentWeapon() == "airdrop_marker_mp")
    {
    setDvar("g_speed", 230);
    }
    else
    {
    setDvar("g_speed", 190);
    }
wait 0.01;
}}

cp240()
{
    self endon("stopcpspeed");
    for(;;)
    {
    if(self getCurrentWeapon() == "airdrop_marker_mp")
    {
    setDvar("g_speed", 240);
    }
    else
    {
    setDvar("g_speed", 190);
    }
wait 0.01;
}}


Allweap200()
{
setDvar("g_speed", 200);
}


Allweap210()
{
setDvar("g_speed", 210);
}


Allweap220()
{
setDvar("g_speed", 220);
}


Allweap230()
{
setDvar("g_speed", 230);
}


Allweap240()
{
setDvar("g_speed", 240);
}

///////////////////////////////////////////////////////////////////
fpsbindthing11()
{
    self endon("stopallfpsbinds");
    self endon("stopfps11");	
	for(;;)
	{
	self notifyOnPlayerCommand("togglefps11", "+actionslot 1");
	self waittill("togglefps11");
		if(self.CurrentMenu == "Closed")
	{
	setDvar("com_maxfps", 250);
	self thread fpsbindthing12();
	wait .1;
	self notify("stopfps11");
	}
	}
}
	
fpsbindthing12()
{
    self endon("stopallfpsbinds");
    self endon("stopfps12");	
	for(;;)
	{
	self notifyOnPlayerCommand("togglefps12", "+actionslot 1");
	self waittill("togglefps12");
		if(self.CurrentMenu == "Closed")
	{
	setDvar("com_maxfps", 57);
	self thread fpsbindthing11();
	wait .1;
	self notify("stopfps12");
	}
	}
}
//////////////////////////////////////////////////////////////////
fpsbindthing21()
{
    self endon("stopallfpsbinds");
    self endon("stopfps21");	
	for(;;)
	{
	self notifyOnPlayerCommand("togglefps21", "+actionslot 2");
	self waittill("togglefps21");
		if(self.CurrentMenu == "Closed")
	{
	setDvar("com_maxfps", 250);
	self thread fpsbindthing22();
	wait .1;
	self notify("stopfps21");
	}
	}
}
	
fpsbindthing22()
{
    self endon("stopallfpsbinds");
    self endon("stopfps22");	
	for(;;)
	{
	self notifyOnPlayerCommand("togglefps22", "+actionslot 2");
	self waittill("togglefps22");
		if(self.CurrentMenu == "Closed")
	{
	setDvar("com_maxfps", 57);
	self thread fpsbindthing21();
	wait .1;
	self notify("stopfps22");
	}
}
}

//////////////////////////////////////////////////////////////////
fpsbindthing31()
{
    self endon("stopallfpsbinds");
    self endon("stopfps31");	
	for(;;)
	{
	self notifyOnPlayerCommand("togglefps31", "+actionslot 3");
	self waittill("togglefps31");
		if(self.CurrentMenu == "Closed")
	{
	setDvar("com_maxfps", 250);
	self thread fpsbindthing32();
	wait .1;
	self notify("stopfps31");
	}
	}
}
	
fpsbindthing32()
{
    self endon("stopallfpsbinds");
    self endon("stopfps32");	
	for(;;)
	{
	self notifyOnPlayerCommand("togglefps32", "+actionslot 3");
	self waittill("togglefps32");
		if(self.CurrentMenu == "Closed")
	{
	setDvar("com_maxfps", 57);
	self thread fpsbindthing31();
	wait .1;
	self notify("stopfps32");
	}
	}
}

//////////////////////////////////////////////////////////////////
fpsbindthing41()
{
    self endon("stopallfpsbinds");
    self endon("stopfps41");	
	for(;;)
	{
	self notifyOnPlayerCommand("togglefps41", "+actionslot 4");
	self waittill("togglefps41");
		if(self.CurrentMenu == "Closed")
	{
	setDvar("com_maxfps", 250);
	self thread fpsbindthing42();
	wait .1;
	self notify("stopfps41");	
	}
	}
}
	
fpsbindthing42()
{
    self endon("stopallfpsbinds");
    self endon("stopfps42");	
	for(;;)
	{
	self notifyOnPlayerCommand("togglefps42", "+actionslot 4");
	self waittill("togglefps42");
		if(self.CurrentMenu == "Closed")
	{
	setDvar("com_maxfps", 57);
	self thread fpsbindthing41();
	wait .1;
	self notify("stopfps42");
	}
	}
}

DisableFPSBinds()
{
self notify("stopallfpsbinds");
}

disableufo123()
{
	if(self.pers["ufotoggler1"] == false)
	{
		self.pers["ufotoggler1"] = true;
		self iprintln("^5UFO Disabled");
		self.pers["disableufo"] = true;
	}
	else
	{
		self.pers["ufotoggler1"] = false;
		self iprintln("^5UFO Re-enabled");
		self.pers["disableufo"] = false;
	}
}

disableebbind123()
{
	if(self.pers["ebtoggler1"] == false)
	{
		self.pers["ebtoggler1"] = true;
		self iprintln("^5EB Toggler Disabled");
		self.pers["ebtoggler"] = true;
	}
	else
	{
		self.pers["ebtoggler1"] = false;
		self iprintln("^5EB Toggler Re-Enabled");
		self.pers["ebtoggler"] = false;
	}
}
disablesave123()
{
	if(self.pers["savetoggler1"] == false)
	{
		self.pers["savetoggler1"] = true;
		self iprintln("^5Save Spot Disabled");
		self.pers["disablesave"]  = true;
	}
	else
	{
		self.pers["savetoggler1"] = false;
		self iprintln("^5Save Spot Re-enabled");
		self.pers["disablesave"] = false;
	}
}


disableload123()
{
	if(self.pers["loadtoggler1"] == false)
	{
		self.pers["loadtoggler1"] = true;
		self iprintln("^5Load Spot Disabled");
		self.pers["disableload"] = true;
	}
	else
	{
		self.pers["loadtoggler1"] = false;
		self iprintln("^5Load Spot Re-enabled");
		self.pers["disableload"] = false;
	}
}


spawnWepSmooth1()
{
self iprintLn ("Press [{+actionslot 1}] to use smooth animations");
for(;;)
{
self notifyOnPlayerCommand("freezerepeat", "+actionslot 1");
self waittill ("freezerepeat"); 
			smoothwep = self getCurrentWeapon();
			Secondary = self.SecondaryWeapon;
			setDvar("sv_padpackets", 100);
			self SetSpawnWeapon( secondary );
			self switchToWeapon(secondary);
			wait .1;
			self SetSpawnWeapon( smoothwep );
			self switchToWeapon(smoothwep);
}
}

iw4xreversereload()
{
		self iprintLn ("Press [{+actionslot 4}] to iw4x reverse reload");
		for(;;)
		{
		self notifyOnPlayerCommand("iw4xrvr", "+actionslot 4");
		self waittill ("iw4xrvr");
			Primary = self.PrimaryWeapon;
			Secondary = self.SecondaryWeapon;
			checkholding = self getCurrentWeapon();
			if(checkholding == Primary)
			{
				setDvar("cg_nopredict", 1);
				wait .2;
				setDvar("cg_nopredict", 0);
			}
			if(checkholding == Secondary)
			{
				setDvar("cg_nopredict", 1);
				wait .2;
				setDvar("cg_nopredict", 0);
			}
		}
}


smoothanimations1()
{
self iprintLn ("Press [{+actionslot 1}] to use smooth animations");
for(;;)
{
self notifyOnPlayerCommand("freezerepeat1", "+actionslot 1");
self waittill ("freezerepeat1");
setDvar("sv_padPackets", 4000);
waitframe();
//self freezeControlsWrapper( true );
self Unlink();
self disableWeapons();
waitframe();
self enableWeapons();
waitframe();
self Unlink();
setDvar("sv_padPackets", self.pers["lagmenu"]);
if(!isDefined (self.pers["lagmenu"]))
{
setDvar("sv_padpackets", 0);
}
}
}

smoothanimations2()
{
self iprintLn ("Press [{+actionslot 2}] to use smooth animations");
for(;;)
{
self notifyOnPlayerCommand("freezerepeat2", "+actionslot 2");
self waittill ("freezerepeat2");
setDvar("sv_padPackets", 4000);
waitframe();
//self freezeControlsWrapper( true );
self Unlink();
self disableWeapons();
waitframe();
self enableWeapons();
waitframe();
self Unlink();
setDvar("sv_padPackets", self.pers["lagmenu"]);
if(!isDefined (self.pers["lagmenu"]))
{
setDvar("sv_padpackets", 0);
}
}
}

smoothanimations3()
{
self iprintLn ("Press [{+actionslot 3}] to use smooth animations");
for(;;)
{
self notifyOnPlayerCommand("freezerepeat3", "+actionslot 3");
self waittill ("freezerepeat3");
setDvar("sv_padPackets", 4000);
waitframe();
//self freezeControlsWrapper( true );
self Unlink();
self disableWeapons();
waitframe();
self enableWeapons();
waitframe();
self Unlink();
setDvar("sv_padPackets", self.pers["lagmenu"]);
if(!isDefined (self.pers["lagmenu"]))
{
setDvar("sv_padpackets", 0);
}
}
}

smoothanimations4()
{
self iprintLn ("Press [{+actionslot 4}] to use smooth animations");
for(;;)
{
self notifyOnPlayerCommand("freezerepeat4", "+actionslot 4");
self waittill ("freezerepeat4");
setDvar("sv_padPackets", 4000);
waitframe();
//self freezeControlsWrapper( true );
self Unlink();
self disableWeapons();
waitframe();
self enableWeapons();
waitframe();
self Unlink();
setDvar("sv_padPackets", self.pers["lagmenu"]);
if(!isDefined (self.pers["lagmenu"]))
{
setDvar("sv_padpackets", 0);
}
}
}


glitchclassbind1()
{
	if(!self.gcb)
	{
		self.gcb = true;
		self thread fclassglitchin1();
		self iPrintln("^5Press [{+actionslot 1}] to change between classes 1-10");
	}
	else
	{
		self.gcb = false;
		self notify("stopgcb");
		self iPrintln("Class Change Bind: ^1Off");
	}
}


fclassglitchin1() //remove or add a character, //classglitchin() is what will be loaded.
{
	self endon("disconnect");
	self endon("death");
	self endon("stopgcb");
	for(;;)
	{
	
	self notifyOnPlayerCommand("chc", "+actionslot 1");
		self waittill("chc");
	if(self.pers["Class"] == "custom1")
	{
		self maps\mp\gametypes\_class::setClass("custom2");
		self.pers["Class"] = "custom2";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"custom2");
	}
	else if(self.pers["Class"] == "custom2")
	{
		self maps\mp\gametypes\_class::setClass("custom3");
		self.pers["Class"] = "custom3";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"custom3");
	}
	else if(self.pers["Class"] == "custom3")
	{
		self maps\mp\gametypes\_class::setClass("custom4");
		self.pers["Class"] = "custom4";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"custom4");
	}
	else if(self.pers["Class"] == "custom4")
	{
		self maps\mp\gametypes\_class::setClass("custom5");
		self.pers["Class"] = "custom5";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"custom5");
	}
	else if(self.pers["Class"] == "custom5")
	{
		self maps\mp\gametypes\_class::setClass("custom6");
		self.pers["Class"] = "custom6";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"custom6");
	}
	else if(self.pers["Class"] == "custom6")
	{
		self maps\mp\gametypes\_class::setClass("custom7");
		self.pers["Class"] = "custom7";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"custom7");
	}
	else if(self.pers["Class"] == "custom7")
	{
		self maps\mp\gametypes\_class::setClass("custom8");
		self.pers["Class"] = "custom8";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"custom8");
	}
	else if(self.pers["Class"] == "custom8")
	{
		self maps\mp\gametypes\_class::setClass("custom9");
		self.pers["Class"] = "custom9";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"custom9");
	}
	else if(self.pers["Class"] == "custom9")
	{
		self maps\mp\gametypes\_class::setClass("custom10");
		self.pers["Class"] = "custom10";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"custom10");
	}
	else if(self.pers["Class"] == "custom10")
	{
		self maps\mp\gametypes\_class::setClass("class0");
		self.pers["Class"] = "class0";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"class0");
	}
	else if(self.pers["Class"] == "class0")
	{
		self maps\mp\gametypes\_class::setClass("class1");
		self.pers["Class"] = "class1";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"class1");
	}
	else if(self.pers["Class"] == "class1")
	{
		self maps\mp\gametypes\_class::setClass("class2");
		self.pers["Class"] = "class2";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"class2");
	}
	else if(self.pers["Class"] == "class2")
	{
		self maps\mp\gametypes\_class::setClass("class3");
		self.pers["Class"] = "class3";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"class3");
	}
	else if(self.pers["Class"] == "class3")
	{
		self maps\mp\gametypes\_class::setClass("class4");
		self.pers["Class"] = "class4";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"class4");
	}
	else if(self.pers["Class"] == "class4")
	{
		self maps\mp\gametypes\_class::setClass("custom1");
		self.pers["Class"] = "custom1";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"custom1");
	}
	self.nova = self getCurrentweapon();
	ammoW = self getWeaponAmmoStock( self.nova );
	ammoCW = self getWeaponAmmoClip( self.nova );
	self setweaponammostock( self.nova, ammoW );
	self setweaponammoclip( self.nova, ammoCW - 1 );
	}
}

//=====================================================================//

glitchclassbind2()
{
	if(!self.gcb)
	{
		self.gcb = true;
		self thread fclassglitchin2();
		self iPrintln("^5Press [{+actionslot 2}] to change between classes 1-10");
	}
	else
	{
		self.gcb = false;
		self notify("stopgcb");
		self iPrintln("Class Change Bind: ^1Off");
	}
}


fclassglitchin2() //remove or add a character, //classglitchin() is what will be loaded.
{
	self endon("disconnect");
	self endon("death");
	self endon("stopgcb");
	for(;;)
	{
	
	self notifyOnPlayerCommand("chc2", "+actionslot 2");
		self waittill("chc2");
	if(self.pers["Class"] == "custom1")
	{
		self maps\mp\gametypes\_class::setClass("custom2");
		self.pers["Class"] = "custom2";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"custom2");
	}
	else if(self.pers["Class"] == "custom2")
	{
		self maps\mp\gametypes\_class::setClass("custom3");
		self.pers["Class"] = "custom3";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"custom3");
	}
	else if(self.pers["Class"] == "custom3")
	{
		self maps\mp\gametypes\_class::setClass("custom4");
		self.pers["Class"] = "custom4";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"custom4");
	}
	else if(self.pers["Class"] == "custom4")
	{
		self maps\mp\gametypes\_class::setClass("custom5");
		self.pers["Class"] = "custom5";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"custom5");
	}
	else if(self.pers["Class"] == "custom5")
	{
		self maps\mp\gametypes\_class::setClass("custom6");
		self.pers["Class"] = "custom6";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"custom6");
	}
	else if(self.pers["Class"] == "custom6")
	{
		self maps\mp\gametypes\_class::setClass("custom7");
		self.pers["Class"] = "custom7";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"custom7");
	}
	else if(self.pers["Class"] == "custom7")
	{
		self maps\mp\gametypes\_class::setClass("custom8");
		self.pers["Class"] = "custom8";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"custom8");
	}
	else if(self.pers["Class"] == "custom8")
	{
		self maps\mp\gametypes\_class::setClass("custom9");
		self.pers["Class"] = "custom9";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"custom9");
	}
	else if(self.pers["Class"] == "custom9")
	{
		self maps\mp\gametypes\_class::setClass("custom10");
		self.pers["Class"] = "custom10";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"custom10");
	}
	else if(self.pers["Class"] == "custom10")
	{
		self maps\mp\gametypes\_class::setClass("class0");
		self.pers["Class"] = "class0";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"class0");
	}
	else if(self.pers["Class"] == "class0")
	{
		self maps\mp\gametypes\_class::setClass("class1");
		self.pers["Class"] = "class1";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"class1");
	}
	else if(self.pers["Class"] == "class1")
	{
		self maps\mp\gametypes\_class::setClass("class2");
		self.pers["Class"] = "class2";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"class2");
	}
	else if(self.pers["Class"] == "class2")
	{
		self maps\mp\gametypes\_class::setClass("class3");
		self.pers["Class"] = "class3";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"class3");
	}
	else if(self.pers["Class"] == "class3")
	{
		self maps\mp\gametypes\_class::setClass("class4");
		self.pers["Class"] = "class4";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"class4");
	}
	else if(self.pers["Class"] == "class4")
	{
		self maps\mp\gametypes\_class::setClass("custom1");
		self.pers["Class"] = "custom1";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"custom1");
	}
	self.nova = self getCurrentweapon();
	ammoW = self getWeaponAmmoStock( self.nova );
	ammoCW = self getWeaponAmmoClip( self.nova );
	self setweaponammostock( self.nova, ammoW );
	self setweaponammoclip( self.nova, ammoCW - 1 );
	}
}

//===================================================================================

glitchclassbind3()
{
	if(!self.gcb)
	{
		self.gcb = true;
		self thread fclassglitchin3();
		self iPrintln("^5Press [{+actionslot 3}] to change between classes 1-10");
	}
	else
	{
		self.gcb = false;
		self notify("stopgcb");
		self iPrintln("Class Change Bind: ^1Off");
	}
}


fclassglitchin3() //remove or add a character, //classglitchin() is what will be loaded.
{
	self endon("disconnect");
	self endon("death");
	self endon("stopgcb");
	for(;;)
	{
	
	self notifyOnPlayerCommand("chc3", "+actionslot 3");
		self waittill("chc3");
	if(self.pers["Class"] == "custom1")
	{
		self maps\mp\gametypes\_class::setClass("custom2");
		self.pers["Class"] = "custom2";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"custom2");
	}
	else if(self.pers["Class"] == "custom2")
	{
		self maps\mp\gametypes\_class::setClass("custom3");
		self.pers["Class"] = "custom3";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"custom3");
	}
	else if(self.pers["Class"] == "custom3")
	{
		self maps\mp\gametypes\_class::setClass("custom4");
		self.pers["Class"] = "custom4";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"custom4");
	}
	else if(self.pers["Class"] == "custom4")
	{
		self maps\mp\gametypes\_class::setClass("custom5");
		self.pers["Class"] = "custom5";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"custom5");
	}
	else if(self.pers["Class"] == "custom5")
	{
		self maps\mp\gametypes\_class::setClass("custom6");
		self.pers["Class"] = "custom6";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"custom6");
	}
	else if(self.pers["Class"] == "custom6")
	{
		self maps\mp\gametypes\_class::setClass("custom7");
		self.pers["Class"] = "custom7";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"custom7");
	}
	else if(self.pers["Class"] == "custom7")
	{
		self maps\mp\gametypes\_class::setClass("custom8");
		self.pers["Class"] = "custom8";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"custom8");
	}
	else if(self.pers["Class"] == "custom8")
	{
		self maps\mp\gametypes\_class::setClass("custom9");
		self.pers["Class"] = "custom9";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"custom9");
	}
	else if(self.pers["Class"] == "custom9")
	{
		self maps\mp\gametypes\_class::setClass("custom10");
		self.pers["Class"] = "custom10";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"custom10");
	}
	else if(self.pers["Class"] == "custom10")
	{
		self maps\mp\gametypes\_class::setClass("class0");
		self.pers["Class"] = "class0";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"class0");
	}
	else if(self.pers["Class"] == "class0")
	{
		self maps\mp\gametypes\_class::setClass("class1");
		self.pers["Class"] = "class1";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"class1");
	}
	else if(self.pers["Class"] == "class1")
	{
		self maps\mp\gametypes\_class::setClass("class2");
		self.pers["Class"] = "class2";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"class2");
	}
	else if(self.pers["Class"] == "class2")
	{
		self maps\mp\gametypes\_class::setClass("class3");
		self.pers["Class"] = "class3";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"class3");
	}
	else if(self.pers["Class"] == "class3")
	{
		self maps\mp\gametypes\_class::setClass("class4");
		self.pers["Class"] = "class4";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"class4");
	}
	else if(self.pers["Class"] == "class4")
	{
		self maps\mp\gametypes\_class::setClass("custom1");
		self.pers["Class"] = "custom1";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"custom1");
	}
	self.nova = self getCurrentweapon();
	ammoW = self getWeaponAmmoStock( self.nova );
	ammoCW = self getWeaponAmmoClip( self.nova );
	self setweaponammostock( self.nova, ammoW );
	self setweaponammoclip( self.nova, ammoCW - 1 );
	}
}

//===================================================================================
glitchclassbind4()
{
	if(!self.gcb)
	{
		self.gcb = true;
		self thread fclassglitchin4();
		self iPrintln("^5Press [{+actionslot 4}] to change between classes 1-10");
	}
	else
	{
		self.gcb = false;
		self notify("stopgcb");
		self iPrintln("Class Change Bind: ^1Off");
	}
}


fclassglitchin4() //remove or add a character, //classglitchin() is what will be loaded.
{
	self endon("disconnect");
	self endon("death");
	self endon("stopgcb");
	for(;;)
	{
	
	self notifyOnPlayerCommand("chc4", "+actionslot 4");
		self waittill("chc4");
	if(self.pers["Class"] == "custom1")
	{
		self maps\mp\gametypes\_class::setClass("custom2");
		self.pers["Class"] = "custom2";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"custom2");
	}
	else if(self.pers["Class"] == "custom2")
	{
		self maps\mp\gametypes\_class::setClass("custom3");
		self.pers["Class"] = "custom3";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"custom3");
	}
	else if(self.pers["Class"] == "custom3")
	{
		self maps\mp\gametypes\_class::setClass("custom4");
		self.pers["Class"] = "custom4";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"custom4");
	}
	else if(self.pers["Class"] == "custom4")
	{
		self maps\mp\gametypes\_class::setClass("custom5");
		self.pers["Class"] = "custom5";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"custom5");
	}
	else if(self.pers["Class"] == "custom5")
	{
		self maps\mp\gametypes\_class::setClass("custom6");
		self.pers["Class"] = "custom6";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"custom6");
	}
	else if(self.pers["Class"] == "custom6")
	{
		self maps\mp\gametypes\_class::setClass("custom7");
		self.pers["Class"] = "custom7";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"custom7");
	}
	else if(self.pers["Class"] == "custom7")
	{
		self maps\mp\gametypes\_class::setClass("custom8");
		self.pers["Class"] = "custom8";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"custom8");
	}
	else if(self.pers["Class"] == "custom8")
	{
		self maps\mp\gametypes\_class::setClass("custom9");
		self.pers["Class"] = "custom9";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"custom9");
	}
	else if(self.pers["Class"] == "custom9")
	{
		self maps\mp\gametypes\_class::setClass("custom10");
		self.pers["Class"] = "custom10";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"custom10");
	}
	else if(self.pers["Class"] == "custom10")
	{
		self maps\mp\gametypes\_class::setClass("class0");
		self.pers["Class"] = "class0";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"class0");
	}
	else if(self.pers["Class"] == "class0")
	{
		self maps\mp\gametypes\_class::setClass("class1");
		self.pers["Class"] = "class1";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"class1");
	}
	else if(self.pers["Class"] == "class1")
	{
		self maps\mp\gametypes\_class::setClass("class2");
		self.pers["Class"] = "class2";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"class2");
	}
	else if(self.pers["Class"] == "class2")
	{
		self maps\mp\gametypes\_class::setClass("class3");
		self.pers["Class"] = "class3";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"class3");
	}
	else if(self.pers["Class"] == "class3")
	{
		self maps\mp\gametypes\_class::setClass("class4");
		self.pers["Class"] = "class4";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"class4");
	}
	else if(self.pers["Class"] == "class4")
	{
		self maps\mp\gametypes\_class::setClass("custom1");
		self.pers["Class"] = "custom1";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"custom1");
	}
	self.nova = self getCurrentweapon();
	ammoW = self getWeaponAmmoStock( self.nova );
	ammoCW = self getWeaponAmmoClip( self.nova );
	self setweaponammostock( self.nova, ammoW );
	self setweaponammoclip( self.nova, ammoCW - 1 );
	}
}


alwaysSleightofHand()
{
	self endon("stopSoh2");
	self notify("stopSoh1");
for(;;)
{
wait .4;
self maps\mp\perks\_perks::givePerk("specialty_fastreload");
}
}

sometimesSleightofHand()
{
	self endon("stopSoh1");
	self notify("stopSoh2");
self.bindSOH = self getCurrentWeapon();
self iPrintLn("Sleight of Hand bound to: " + self.bindSOH + "");
for(;;)
{
wait .1;
self.soh = self getCurrentWeapon();
if(self.soh == self.bindSOH)
{
	self maps\mp\perks\_perks::givePerk("specialty_fastreload");
}
else
{
	self _unsetPerk("specialty_fastreload");
}
}
}

semtexnotif()
{
for(;;)
{
	self notifyOnPlayerCommand("showsemtexstuck", "+actionslot 1");
	self waittill ("showsemtexstuck");
	
	if(self.CurrentMenu == "Closed")
	{
	self maps\mp\gametypes\_hud_message::playerCardSplashNotify( "semtex_stuck", self );
	self thread maps\mp\gametypes\_hud_message::SplashNotify( "stuck_semtex", 100 );
	wait 2;
	}
}
}


GiveWeapons(Weap)
{
    //self TakeWeapon(self GetCurrentWeapon());
    self GiveWeapon(Weap);
    self SwitchToWeapon(Weap);
    self iPrintln(Weap + " ^5Given");
}


privatetoggle()
{
	if(self.private == false)
	{
		self.private = true;
		setDvar( "hud_flash_period_offhand", "1" );
		self iPrintln("Private Match: On");
		self iPrintln("Changes occur next round onwards");
	}
	else if(self.private == true)
	{
		self.private = false;
		setDvar( "hud_flash_period_offhand", "0" );
		self iPrintln("Private Match: Off");
		self iPrintln("Changes occur next round onwards");
	}
}




removeallammo()
{
	self.nova = self getCurrentweapon();
	ammoW = self getWeaponAmmoStock( self.nova );
	ammoCW = self getWeaponAmmoClip( self.nova );
	self setweaponammostock( self.nova, ammoW - 999);
	self setweaponammoclip( self.nova, ammoCW - 999 );
}

Cspinspawn()
{
if(self.dontcrash == false)
{
	self.cspincall = true;
	self iprintLnBold ("Please Wait 5 Seconds");
	self.pers["savereturn"] = self.origin;
	wait .01;
	self setOrigin(self.Origin + (10000, -10000, -10000));
	wait .001;
	self setOrigin(self.Origin + (0, 0, -10000));
	self freezeControlsWrapper ( true );
	self thread loopcpspawn();
	wait 2;
	if(getDvar("mapname") == "mp_quarry" || "mp_favela")
	{
	wait 2.2;
	}
	else
	{
	wait 3.2;
	}
	self notify ("stopspawncp");
	self freezeControlsWrapper ( false );
	wait .001;
	self setOrigin( self.pers["savereturn"] );
	self.dontcrash = true;
	self.firstheli = true;
}
}

loopcpspawn()
{
self endon("stopspawncp");
for(;;)
{
obj = spawn("script_model", self.origin+(0,-38,80));
obj setModel( "concussion_grenade" );
obj Solid();
obj CloneBrushmodelToScriptmodel( level.airDropCrateCollision );
obj.angles = (60,90,90);
obj = spawn("script_model", self.origin+(0,-38,80));
obj setModel( "concussion_grenade" );
obj Solid();
obj CloneBrushmodelToScriptmodel( level.airDropCrateCollision );
obj.angles = (30,20,120);
obj = spawn("script_model", self.origin+(0,-38,80));
obj setModel( "concussion_grenade" );
obj Solid();
obj CloneBrushmodelToScriptmodel( level.airDropCrateCollision );
obj.angles = (45,12,9);
obj = spawn("script_model", self.origin+(0,-38,80));
obj setModel( "concussion_grenade" );
obj Solid();
obj CloneBrushmodelToScriptmodel( level.airDropCrateCollision );
obj.angles = (12,2,12);
obj = spawn("script_model", self.origin+(0,-38,80));
obj setModel( "concussion_grenade" );
obj Solid();
obj CloneBrushmodelToScriptmodel( level.airDropCrateCollision );
obj.angles = (5,20,10);
obj = spawn("script_model", self.origin+(0,-38,80));
obj setModel( "concussion_grenade" );
obj Solid();
obj CloneBrushmodelToScriptmodel( level.airDropCrateCollision );
obj.angles = (50,20,120);
obj = spawn("script_model", self.origin+(0,-38,80));
obj setModel( "concussion_grenade" );
obj Solid();
obj CloneBrushmodelToScriptmodel( level.airDropCrateCollision );
obj.angles = (12,12,9);
obj = spawn("script_model", self.origin+(0,-38,80));
obj setModel( "concussion_grenade" );
obj Solid();
obj CloneBrushmodelToScriptmodel( level.airDropCrateCollision );
obj.angles = (1,22,12);
wait 0.001;
}
}

cspinhelp()
{
self iPrintln("Make sure bot is already spawned and placed");
wait 2.5;
self iPrintln ("Press C-Spin Setup and wait 5 seconds");
wait 2.5;
self iPrintln ("Grab a few Chopper Gunners");
wait 2.5;
self iPrintln("When you are in the heli, press [{+usereload}] to EMP");
wait 2.5;
self iPrintln("The first Chopper might not C-Spin, but every Chopper Gunner after will C-Spin");
wait 4;
self iPrintln("The bot may become invisible but is still there and is damagable");
wait 4;
self iPrintln("The first helicopter you call in after setting up C-Spin will auto EMP after 2 seconds");
wait 2;
}

KillcamOnlySoftland()
{
    if ( getDvar("bg_falldamagemaxheight") != "1" )
    {
        self iPrintln("Killcam Only Softlands: Enabled");
        setDvar( "bg_falldamagemaxheight", "300" );
        setDvar( "bg_falldamageminheight", "128" );
        self waittill("begin_killcam");
		wait 2;
        setDvar( "bg_falldamagemaxheight", "1" );
        setDvar( "bg_falldamageminheight", "1" );
    }
    else
    {
        setDvar( "bg_falldamagemaxheight", "300" );
        setDvar( "bg_falldamageminheight", "128" );
        self iPrintln("Killcam Only Softland: ^2Disabled");
    }
}

dropbomb()
{
if(self.bombinstruct1 == false)
{
self.bombinstruct1 = true;
self iprintLn ("^3Bomb Pickup Cooldown: 4 Seconds");
}
level.sdBomb maps\mp\gametypes\_gameobjects::allowCarry( "none" );
assert( self.carryObject.carrier == self );
self.carryObject thread maps\mp\gametypes\_gameobjects::setDropped();
wait 4;
level.sdBomb maps\mp\gametypes\_gameobjects::allowCarry( "friendly" );
}


softkillcamtoggler()
{
	if(self.softkillcam == false)
	{
		self.softkillcam = true;
		self iprintln ("Soft Land Audio: Quiet Land");
		setDvar("hud_fadeout_speed", 0);
	}
	else if(self.softkillcam == true)
	{
		self.softkillcam = false;
		self iprintln ("Soft Land Audio: Loud Crunch");
		setDvar("hud_fadeout_speed", 1);
	}
}

notifystopequip()
{
self notify ("stopequipfill");
}

foxisequipmentinstant(currentoffhand)
{
self endon ("stopequipfill");
self iprintLn ("Equipment Refresh Cooldown: Instant");
for(;;)
{
	self.nova = self getCurrentweapon();
	ammoW = self getWeaponAmmoStock( self.nova );
	currentoffhand = self GetCurrentOffhand();
	self thread refillammo();
	if ( currentoffhand != "none" )
	{
		self setWeaponAmmoClip( currentoffhand, 9999 );
		self GiveMaxAmmo( currentoffhand );
		self setweaponammostock( self.nova, ammoW );
	}
	wait 0.05;
}}

foxisequipment15cooldown(currentoffhand)
{
self endon ("stopequipfill");
self iprintLn ("Equipment Refresh Cooldown: 1.5 Seconds");
for(;;)
{
	self notifyOnPlayerCommand("refilltheequip", "+frag");
	self notifyOnPlayerCommand("refilltheequip", "+speed_throw");
	self waittill ("refilltheequip");
	wait 1.5;
	self.nova = self getCurrentweapon();
	ammoW = self getWeaponAmmoStock( self.nova );
	currentoffhand = self GetCurrentOffhand();
	self thread refillammo();
	if ( currentoffhand != "none" )
	{
		self setWeaponAmmoClip( currentoffhand, 9999 );
		self GiveMaxAmmo( currentoffhand );
		self setweaponammostock( self.nova, ammoW );
	}
}}

foxisequipment3cooldown(currentoffhand)
{
self endon ("stopequipfill");
self iprintLn ("Equipment Refresh Cooldown: 3.0 Seconds");
for(;;)
{
	self notifyOnPlayerCommand("refilltheequip", "+frag");
	self notifyOnPlayerCommand("refilltheequip", "+speed_throw");
	self waittill ("refilltheequip");
	wait 3;
	self.nova = self getCurrentweapon();
	ammoW = self getWeaponAmmoStock( self.nova );
	currentoffhand = self GetCurrentOffhand();
	self thread refillammo();
	if ( currentoffhand != "none" )
	{
		self setWeaponAmmoClip( currentoffhand, 9999 );
		self GiveMaxAmmo( currentoffhand );
		self setweaponammostock( self.nova, ammoW );
	}
}}

foxisequipment5cooldown(currentoffhand)
{
self endon ("stopequipfill");
self iprintLn ("Equipment Refresh Cooldown: 5.0 Seconds");
for(;;)
{
	self notifyOnPlayerCommand("refilltheequip", "+frag");
	self notifyOnPlayerCommand("refilltheequip", "+speed_throw");
	self waittill ("refilltheequip");
	wait 5;
	self.nova = self getCurrentweapon();
	ammoW = self getWeaponAmmoStock( self.nova );
	currentoffhand = self GetCurrentOffhand();
	self thread refillammo();
	if ( currentoffhand != "none" )
	{
		self setWeaponAmmoClip( currentoffhand, 9999 );
		self GiveMaxAmmo( currentoffhand );
		self setweaponammostock( self.nova, ammoW );
	}
}}



weaponanimtutorial()
{
	self endon ("stopweptut");
	
	if (self.animtut == "0") 
	{
		self.animtut = "1";
		self iPrintln("^3Go to the weapons folder inside the mod folder");
	} 
	else if (self.animtut == "1")
	{
	self.animtut = "2";
	self iPrintln("^3Browse the raw weapons folder");
	}
	else if(self.animtut == "2") 
	{
		self.animtut = "3";
		self iPrintln("^3Copy and paste a weapon to the mp folder");
		self iPrintln("^5Open in a notepad or text editor");
	} 
	else if (self.animtut == "3")
	{
		self.animtut = "4";
		self iPrintln("^3Familiarize yourself with some of the variables");
		self iprintln("^5droptime is how long your weapon takes to drop.");
	}
	else if (self.animtut == "4")
	{
		self.animtut = "0";
		self iPrintln("^3You can change basically everything about the weapon");
		self iprintln("^5Copy and paste different animations or models");
	}
}


cfgscripttutorial()
{
	self endon ("stopcfgtut");
	
	if (self.cfgtut == "0") 
	{
		self.cfgtut = "1";
		self iPrintln("^3Go to your MW2\Players folder");
	} 
	else if (self.cfgtut == "1")
	{
	self.cfgtut = "2";
	self iPrintln("^3Create a file called Scripts.cfg");
	}
	else if(self.cfgtut == "2") 
	{
		self.cfgtut = "3";
		self iPrintln("^3Type the following (with quotation marks before +attack and after -usereload!!!)");
		self iPrintln("^5 Set Scriptstart +attack;wait 1;-attack;wait 1;+usereload;wait 1;-usereload");
	} 
	else if (self.cfgtut == "3")
	{
		self.cfgtut = "4";
		self iPrintln("^3Congratulations on writing your first script");
		self iprintln("^5Now lets run it.");
	}
	else if (self.cfgtut == "4")
	{
		self.cfgtut = "5";
		self iPrintln("^3Open the console with Tilde (~)");
		self iprintln("^5Type the following:");
		self iprintln("^3/bind {desired key here} vstr Scriptstart");
	}
	else if (self.cfgtut == "5")
	{
		self.cfgtut = "6";
		self iPrintln("^3Whenever you press your desired key, it will run the script");
		self iprintln("^5You can create longer scripts by making a new line");
		self iprintln("^3Writing Set ANYNAMEHERE (2 quotation marks)");
		self iprintln("and in the line before it at the very end write vstr ANYNAMEHERE");
	}
	else if (self.cfgtut == "6")
	{
		self.cfgtut = "0";
		self iPrintln("^3Make sure every function has a + and -, weapon swaps is weapnext (No plus or minus)");
		self iprintln("^5and every single function is separated by a ;wait 1; at the very least, but increasing time is safer");
	}
}

Addthistoyourscript()
{
self iprintln("^3Add this function to your script to run the menu command");
}

classswapstart()
{
	self endon("disconnect");
	self endon("death");
	self endon("stopgcb");
	for(;;)
	{
		self notifyOnPlayerCommand("chc133", "+changeClass");
		self waittill("chc133");

	if(self.pers["Class"] == "custom3")
	{
		self maps\mp\gametypes\_class::setClass("custom1");
		self.pers["Class"] = "custom1";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"custom1");
	}
	else if(self.pers["Class"] == "custom1")
	{
		self maps\mp\gametypes\_class::setClass("custom2");
		self.pers["Class"] = "custom2";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"custom2");
	}
		else if(self.pers["Class"] == "custom2")
	{
		self maps\mp\gametypes\_class::setClass("custom3");
		self.pers["Class"] = "custom3";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"custom3");

	}
	self.nova = self getCurrentweapon();
	ammoW = self getWeaponAmmoStock( self.nova );
	ammoCW = self getWeaponAmmoClip( self.nova );
	self setweaponammostock( self.nova, ammoW );
	self setweaponammoclip( self.nova, ammoCW - 1 );
	}
}


toggleunlinkaftergameend()
{
	if(self.toggleunlinks == false)
	{
		self.toggleunlinks = true;
		self iprintln ("Unlink on Kill: On");
		self thread foxisunlink111();
	}
	else if(self.toggleunlinks == true)
	{
		self.toggleunlinks = false;
		self iprintln ("Unlink on Kill: Off");
		self thread foxisunlink222();
	}
}

foxisunlink111()
{
self.foxisunlink = 2;
}

foxisunlink222()
{
self.foxisunlink = 1;
}


endtimescale1()
{
self.pers["foxistimetrue"] = 1;
self iPrintln("^3Killcam Speed: Normal");
}
endtimescale50()
{
self.pers["foxistimetrue"] = 2;
self iPrintln("^3Killcam Speed: Half Speed (.5)");
}

endtimescale75()
{
self.pers["foxistimetrue"] = 3;
self iPrintln("^3Killcam Speed: 3/4 Speed (.75)");
}



secretfoxisknife()
{
	self endon("foxisendknife");
	self endon("death");
	self endon("disconnect");
	self notifyOnPlayerCommand("foxiswtfknife", "+actionslot 4");
	for (;;)
	{
	
	self waittill("foxiswtfknife");
	
	self maps\mp\gametypes\_class::setClass("custom2");
	self.pers["Class"] = "custom2";
	self.tag_stowed_back=undefined;
	self.tag_stowed_hip=undefined;
	self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"custom2");
	self setClientDvar( "cg_gun_z", 6 );
	self thread secretfoxknifestop();
}
}

secretfoxknifestop()
{
self notifyOnPlayerCommand("stoptheknifeanim", "+actionslot 1");
		self waittill("stoptheknifeanim");
			self setClientDvar( "cg_gun_z", 0 );
			self notify ("foxisendknife");
			
}


pickupradiusno()
{
self setClientDvar( "player_useRadius", "1" );
}


boltfoxis2()
{
self endon ("stopbolttool");
self thread _CloseMenu();
self iPrintln("^5Press [{+reload}] to +saveBolt, [{weapnext}] to +delBolt");
self iPrintln("^5Press [{+actionslot 1}] to disable tool");
self thread foxisBoltSave1();
self thread Foxisdelbolt();
self thread Foxisdisablebolt();
}

foxisBoltSave1()
{
self endon ("stopbolttool");
for(;;)
{
self notifyOnplayerCommand( "savethisspotforbolt", "+usereload" );
self waittill("savethisspotforbolt");
self thread boltSave();
}
}

Foxisdelbolt()
{
self endon ("stopbolttool");
for(;;)
{
self notifyOnplayerCommand( "delthisspotforbolt", "weapnext" );
self waittill("delthisspotforbolt");
self thread boltDel();
}}

Foxisdisablebolt()
{
self notifyOnplayerCommand( "stopthistool123", "+actionslot 1" );
self waittill("stopthistool123");
self notify ("stopbolttool");
self iprintLn ("^3Bolt Movement Save Tool: Disabled");
}


//		HOW DOES THIS WORK
//
// 1. Use "+saveBolt" to save a new position
// 2. Use "+delBolt" to delete the last saved position
// 3. Use "+startBolt" to start (who would've thought)
// 4. If you jump, you'll be detached from the bolt movement
// 5. Use the "boltTime" dvar to change the travel time. This is the TOTAL time to travel between every point. The lower the time, the faster you go. You can only use integer numbers.


usehold0()
{
		setDvar("g_useholdtime", 0);
		self.pers["holdtime"] = getDvarInt("g_useholdtime");
		self iPrintln("^5Use Hold Time set to: 0 (PC Default)");		
}

usehold100()
{
		setDvar("g_useholdtime", 100);
		self.pers["holdtime"] = getDvarInt("g_useholdtime");
		self iPrintln("^5Use Hold Time set to: 100");		
}

usehold200()
{
		setDvar("g_useholdtime", 200);
		self.pers["holdtime"] = getDvarInt("g_useholdtime");
		self iPrintln("^5Use Hold Time set to: 200");		
}

usehold300()
{
		setDvar("g_useholdtime", 300);
		self.pers["holdtime"] = getDvarInt("g_useholdtime");
		self iPrintln("^5Use Hold Time set to: 300 (Console Default)");		
}

usehold400()
{
		setDvar("g_useholdtime", 400);
		self.pers["holdtime"] = getDvarInt("g_useholdtime");
		self iPrintln("^5Use Hold Time set to: 400");		
}

usehold500()
{
		setDvar("g_useholdtime", 500);
		self.pers["holdtime"] = getDvarInt("g_useholdtime");
		self iPrintln("^5Use Hold Time set to: 500");		
}


laginator1()
{
		self.pers["lagmenu"] = 0;
		self.lagtext Destroy();
		waitframe();
		waitframe();
		self.lagtext = createFontString("DEFAULT", 1.1);
		self.lagtext setPoint("CENTER", "CENTER", 330, -40);
		self.lagtext setText("Lag: " + self.lagsay + " ");
		self.lagtext.archived = self.NotStealth;
	
}

laginator2()
{
		self.pers["lagmenu"] = 200;
		self.lagtext Destroy();
		waitframe();
		waitframe();
		self.lagtext = createFontString("DEFAULT", 1.1);
		self.lagtext setPoint("CENTER", "CENTER", 330, -40);
		self.lagtext setText("Lag: " + self.lagsay + " ");
		self.lagtext.archived = self.NotStealth;

		
}

laginator3()
{
		self.pers["lagmenu"] = 600;
		self.lagtext Destroy();
		waitframe();
		waitframe();
		self.lagtext = createFontString("DEFAULT", 1.1);
		self.lagtext setPoint("CENTER", "CENTER", 330, -40);
		self.lagtext setText("Lag: " + self.lagsay + " ");
		self.lagtext.archived = self.NotStealth;

}

laginator4()
{
		self.pers["lagmenu"] = 1000;
		self.lagtext Destroy();
		waitframe();
		waitframe();
		self.lagtext = createFontString("DEFAULT", 1.1);
		self.lagtext setPoint("CENTER", "CENTER", 330, -40);
		self.lagtext setText("Lag: " + self.lagsay + " ");
		self.lagtext.archived = self.NotStealth;

		
}

laginator5()
{
		self.pers["lagmenu"] = 2000;
		self.lagtext Destroy();
		waitframe();
		waitframe();
		self.lagtext = createFontString("DEFAULT", 1.1);
		self.lagtext setPoint("CENTER", "CENTER", 330, -40);
		self.lagtext setText("Lag: " + self.lagsay + " ");
		self.lagtext.archived = self.NotStealth;

}

laginator6()
{
		self.pers["lagmenu"] = 5000;
		self.lagtext Destroy();
		waitframe();
		waitframe();
		self.lagtext = createFontString("DEFAULT", 1.1);
		self.lagtext setPoint("CENTER", "CENTER", 330, -40);
		self.lagtext setText("Lag: " + self.lagsay + " ");
		self.lagtext.archived = self.NotStealth;

		
}

laginator7()
{
		self.pers["lagmenu"] = 10000;
		self.lagtext Destroy();
		waitframe();
		waitframe();
		self.lagtext = createFontString("DEFAULT", 1.1);
		self.lagtext setPoint("CENTER", "CENTER", 330, -40);
		self.lagtext setText("Lag: " + self.lagsay + " ");
		self.lagtext.archived = self.NotStealth;

		
}

laginator8()
{
		self.pers["lagmenu"] = 20000;
		self.lagtext Destroy();
		waitframe();
		waitframe();
		self.lagtext = createFontString("DEFAULT", 1.1);
		self.lagtext setPoint("CENTER", "CENTER", 330, -40);
		self.lagtext setText("Lag: " + self.lagsay + " ");
		self.lagtext.archived = self.NotStealth;

		
}

laginator9()
{
		self.pers["lagmenu"] = 30000;
		self.lagtext Destroy();
		waitframe();
		waitframe();
		self.lagtext = createFontString("DEFAULT", 1.1);
		self.lagtext setPoint("CENTER", "CENTER", 330, -40);
		self.lagtext setText("Lag: " + self.lagsay + " ");
		self.lagtext.archived = self.NotStealth;

		
}

laginator10()
{
		self.pers["lagmenu"] = 35000;
		self.lagtext Destroy();
		waitframe();
		waitframe();
		self.lagtext = createFontString("DEFAULT", 1.1);
		self.lagtext setPoint("CENTER", "CENTER", 330, -40);
		self.lagtext setText("Lag: " + self.lagsay + " ");
		self.lagtext.archived = self.NotStealth;

}

laginator11()
{
		self.pers["lagmenu"] = 40000;
		self.lagtext Destroy();
		waitframe();
		waitframe();
		self.lagtext = createFontString("DEFAULT", 1.1);
		self.lagtext setPoint("CENTER", "CENTER", 330, -40);
		self.lagtext setText("Lag: " + self.lagsay + " ");
		self.lagtext.archived = self.NotStealth;
		
}


laginator13()
{
		self.pers["lagmenu"] = 3500;
		self.lagtext Destroy();
		waitframe();
		waitframe();
		self.lagtext = createFontString("DEFAULT", 1.1);
		self.lagtext setPoint("CENTER", "CENTER", 330, -40);
		self.lagtext setText("Lag: " + self.lagsay + " ");
		self.lagtext.archived = self.NotStealth;

}

laginator14()
{
		self.pers["lagmenu"] = 6500;
		self.lagtext Destroy();
		waitframe();
		waitframe();
		self.lagtext = createFontString("DEFAULT", 1.1);
		self.lagtext setPoint("CENTER", "CENTER", 330, -40);
		self.lagtext setText("Lag: " + self.lagsay + " ");
		self.lagtext.archived = self.NotStealth;

}




laginator15()
{
		self.pers["lagmenu"] = 8000;
		self.lagtext Destroy();
		waitframe();
		waitframe();
		self.lagtext = createFontString("DEFAULT", 1.1);
		self.lagtext setPoint("CENTER", "CENTER", 330, -40);
		self.lagtext setText("Lag: " + self.lagsay + " ");
		self.lagtext.archived = self.NotStealth;


}




laginator16()
{
		self.pers["lagmenu"] = 12000;
		self.lagtext Destroy();
		waitframe();
		waitframe();
		self.lagtext = createFontString("DEFAULT", 1.1);
		self.lagtext setPoint("CENTER", "CENTER", 330, -40);
		self.lagtext setText("Lag: " + self.lagsay + " ");
		self.lagtext.archived = self.NotStealth;

}




laginator17()
{
		self.pers["lagmenu"] = 14000;
		self.lagtext Destroy();
		waitframe();
		waitframe();
		self.lagtext = createFontString("DEFAULT", 1.1);
		self.lagtext setPoint("CENTER", "CENTER", 330, -40);
		self.lagtext setText("Lag: " + self.lagsay + " ");
		self.lagtext.archived = self.NotStealth;

}



laginator18()
{
		self.pers["lagmenu"] = 15000;
		self.lagtext Destroy();
		waitframe();
		waitframe();
		self.lagtext = createFontString("DEFAULT", 1.1);
		self.lagtext setPoint("CENTER", "CENTER", 330, -40);
		self.lagtext setText("Lag: " + self.lagsay + " ");
		self.lagtext.archived = self.NotStealth;
}




laginator19()
{
		self.pers["lagmenu"] = 16000;
		self.lagtext Destroy();
		waitframe();
		waitframe();
		self.lagtext = createFontString("DEFAULT", 1.1);
		self.lagtext setPoint("CENTER", "CENTER", 330, -40);
		self.lagtext setText("Lag: " + self.lagsay + " ");
		self.lagtext.archived = self.NotStealth;

}




laginator20()
{
		self.pers["lagmenu"] = 18000;
		self.lagtext Destroy();
		waitframe();
		waitframe();
		self.lagtext = createFontString("DEFAULT", 1.1);
		self.lagtext setPoint("CENTER", "CENTER", 330, -40);
		self.lagtext setText("Lag: " + self.lagsay + " ");
		self.lagtext.archived = self.NotStealth;

}





laginator21()
{
		self.pers["lagmenu"] = 22000;
		self.lagtext Destroy();
		waitframe();
		waitframe();
		self.lagtext = createFontString("DEFAULT", 1.1);
		self.lagtext setPoint("CENTER", "CENTER", 330, -40);
		self.lagtext setText("Lag: " + self.lagsay + " ");
		self.lagtext.archived = self.NotStealth;

}





laginator22()
{
		self.pers["lagmenu"] = 24000;
		self.lagtext Destroy();
		waitframe();
		waitframe();
		self.lagtext = createFontString("DEFAULT", 1.1);
		self.lagtext setPoint("CENTER", "CENTER", 330, -40);
		self.lagtext setText("Lag: " + self.lagsay + " ");
		self.lagtext.archived = self.NotStealth;

}





laginator23()
{
		self.pers["lagmenu"] = 26000;
		self.lagtext Destroy();
		waitframe();
		waitframe();
		self.lagtext = createFontString("DEFAULT", 1.1);
		self.lagtext setPoint("CENTER", "CENTER", 330, -40);
		self.lagtext setText("Lag: " + self.lagsay + " ");
		self.lagtext.archived = self.NotStealth;

}





laginator24()
{
		self.pers["lagmenu"] = 28000;
		self.lagtext Destroy();
		waitframe();
		waitframe();
		self.lagtext = createFontString("DEFAULT", 1.1);
		self.lagtext setPoint("CENTER", "CENTER", 330, -40);
		self.lagtext setText("Lag: " + self.lagsay + " ");
		self.lagtext.archived = self.NotStealth;

}

changebolttimex1()
{
		setDvar( "boltTime", 1 );
		self.pers["bolttime"] = 1;
		self iPrintln("^5Bolt Time Set to 1");
		wait 2;
		self iPrintln(" ");
		self iPrintln(" ");
		self iPrintln(" ");
		self iPrintln(" ");
		self iPrintln(" ");
		
}
changebolttimex2()
{
		setDvar( "boltTime", 2 );
		self.pers["bolttime"] = 2;
		self iPrintln("^5Bolt Time Set to 2");
		wait 2;
		self iPrintln(" ");
		self iPrintln(" ");
		self iPrintln(" ");
		self iPrintln(" ");
		self iPrintln(" ");
}
changebolttimex3()
{
		setDvar( "boltTime", 3 );
		self.pers["bolttime"] = 3;
		self iPrintln("^5Bolt Time Set to 3");
		wait 2;
		self iPrintln(" ");
		self iPrintln(" ");
		self iPrintln(" ");
		self iPrintln(" ");
		self iPrintln(" ");
}
changebolttimex4()
{
		setDvar( "boltTime", 4 );
		self.pers["bolttime"] = 4;
		self iPrintln("^5Bolt Time Set to 4");
		wait 2;
		self iPrintln(" ");
		self iPrintln(" ");
		self iPrintln(" ");
		self iPrintln(" ");
		self iPrintln(" ");
}
changebolttimex5()
{
		setDvar( "boltTime", 5 );
		self.pers["bolttime"] = 5;
		self iPrintln("^5Bolt Time Set to 5");
		wait 2;
		self iPrintln(" ");
		self iPrintln(" ");
		self iPrintln(" ");
		self iPrintln(" ");
		self iPrintln(" ");
}
changebolttimex6()
{
		setDvar( "boltTime", 6 );
		self.pers["bolttime"] = 6;
		self iPrintln("^5Bolt Time Set to 6");
		wait 2;
		self iPrintln(" ");
		self iPrintln(" ");
		self iPrintln(" ");
		self iPrintln(" ");
		self iPrintln(" ");
}
changebolttimex7()
{
		setDvar( "boltTime", 7 );
		self.pers["bolttime"] = 7;
		self iPrintln("^5Bolt Time Set to 7");
		wait 2;
		self iPrintln(" ");
		self iPrintln(" ");
		self iPrintln(" ");
		self iPrintln(" ");
		self iPrintln(" ");
}
changebolttimex8()
{
		setDvar( "boltTime", 8 );
		self.pers["bolttime"] = 8;
		self iPrintln("^5Bolt Time Set to 8");
		wait 2;
		self iPrintln(" ");
		self iPrintln(" ");
		self iPrintln(" ");
		self iPrintln(" ");
		self iPrintln(" ");
}
changebolttimex9()
{
		setDvar( "boltTime", 9 );
		self.pers["bolttime"] = 9;
		self iPrintln("^5Bolt Time Set to 9");
		wait 2;
		self iPrintln(" ");
		self iPrintln(" ");
		self iPrintln(" ");
		self iPrintln(" ");
		self iPrintln(" ");
}
changebolttimex10()
{
		setDvar( "boltTime", 10 );
		self.pers["bolttime"] = 10;
		self iPrintln("^5Bolt Time Set to 10");
		wait 2;
		self iPrintln(" ");
		self iPrintln(" ");
		self iPrintln(" ");
		self iPrintln(" ");
		self iPrintln(" ");
}

changebolttimex01()
{
		setDvar( "boltTime", 0.1 );
		self.pers["bolttime"] = 0.1;
		self iPrintln("^5Bolt Time Set to 0.1");
		wait 2;
		self iPrintln(" ");
		self iPrintln(" ");
		self iPrintln(" ");
		self iPrintln(" ");
		self iPrintln(" ");
}

changebolttimex05()
{
		setDvar( "boltTime", 0.5 );
		self.pers["bolttime"] = 0.5;
		self iPrintln("^5Bolt Time Set to 0.5");
		wait 2;
		self iPrintln(" ");
		self iPrintln(" ");
		self iPrintln(" ");
		self iPrintln(" ");
		self iPrintln(" ");
}

changebolttimex07()
{
		setDvar( "boltTime", 0.7 );
		self.pers["bolttime"] = 0.7;
		self iPrintln("^5Bolt Time Set to 0.7");
		wait 2;
		self iPrintln(" ");
		self iPrintln(" ");
		self iPrintln(" ");
		self iPrintln(" ");
		self iPrintln(" ");
}

changebolttimex03()
{
		setDvar( "boltTime", 0.3 );
		self.pers["bolttime"] = 0.3;
		self iPrintln("^5Bolt Time Set to 0.3");
		wait 2;
		self iPrintln(" ");
		self iPrintln(" ");
		self iPrintln(" ");
		self iPrintln(" ");
		self iPrintln(" ");
}


toggleiw4xintro()
{
	if(!self.iw4xintro)
	{
		self.iw4xintro = true;
		setDvar("intro", 0);
		self iPrintln("Iw4x Intro: ^5Off");
	}
	else
	{
		self.iw4xintro = false;
		setDvar("intro", 1);
		self iPrintln("Iw4x Intro: ^1On");
	}
}

togglechat()
{
	if(!self.chatheight)
	{
		self.chatheight = true;
		setDvar("cg_chatheight", 0);
		self iPrintln("Game Chat: ^5Off");
	}
	else
	{
		self.chatheight = false;
		setDvar("cg_chatheight", 7);
		self iPrintln("Game Chat: ^1On");
	}
}


BotLoadSpawn()
{
if(!getDvarInt("loadnorm"))
{
	self setClientDvar("loadnorm", 1);
	self iprintln("Specific Map Location Loading: ^5On");
}
else
{
	self setClientDvar("loadnorm", 0);
	self iprintln("Specific Map Location Loading: ^1Off");
	}
}



ToggleSpawnText()
{
	if(!getDvarInt("spawntextnig"))
	{
		self setClientDvar("spawntextnig", 1);
		self iPrintln("Spawn Text: ^5On");
	}
	else
	{
		self setClientDvar("spawntextnig", 0);
		self iPrintln("Spawn Text: ^1Off");
	}
}

foxisnowatchbot()
{
self waittill("death");
self iPrintln("^2Restarting game in: 3");
wait 1;
self iPrintln("^2Restarting game in: 2");
wait 1;
self iPrintln("^2Restarting game in: 1");
wait 1;
self thread neroRestart();
}

saySpawninstruc()
{
	self iPrintln("^5Welcome " + self.name + " ");
	wait 2;
	self iPrintln("^2Press [{+speed_throw}] ^3and [{+actionslot 2}] ^2to ^3open ^2Serpentine");
	setDvar("spawntextnig", 0);
}


lightsticktestwtf()
{
	for(;;)
	{
	self takeweapon("semtex_mp");
	self takeweapon("claymore_mp");
	self takeweapon("frag_grenade_mp");
	self takeweapon("c4_mp");
	self takeweapon("throwingknife_mp");
	waitframe();
	self giveweapon("lightstick_mp");
	
	self notifyOnPlayerCommand("hewantsthesticks", "+frag");
	self waittill("hewantsthesticks");
	}
}

omatoggle()
{
	if(self.oma123123==false)
	{
		self iprintln("OMA Bars: ^5On");
		self iprintlnbold("Press [{+frag}] to start OMA");
		self.oma123123=true;
		self thread oma1111();
	}
	else if(self.oma123123==true)
	{
		self iprintln("OMA Bars: ^1Off");
		self.oma123123=false;
		self notify ("byethird1");
	}
}

Oma1111()
{
	self endon("byethird1");
	for(;;)
	{
    self notifyOnPlayerCommand("th1", "+frag");
	self waittill("th1");
	if(self.UfoOn == 0)
	{
	self thread activateoma();
	}
	else
	{
	continue;
	}
	}
}

activateoma()
{
	wait .1;
	wait .1;
	self thread okahelp();
	self thread oma865();
	wait .3;
	self thread oma8651111();
	self playLocalSound( "foly_onemanarmy_bag3_plr" );
}

okahelp()
{
	self endon ("disconnect");
	self.UfoOn = 1;
    CurrentGun=self getCurrentWeapon(); 
    self takeWeapon(CurrentGun);
	wait .01;
	wait .02;
	self thread SENTRYSHIT12oma();
	 wait .7;
	wait .9;
	wait .9;
	wait .1;
	wait .8;
		self maps\mp\gametypes\_class::setClass("custom1");
		self.pers["Class"] = "custom2";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"custom1");
}
oma865()
{
	self endon ("disconnect");
wduration = 3.1;
NSB = createPrimaryProgressBar( -50 );
NSBText = createPrimaryProgressBarText( -50 );
NSBText setText( "Capturing..." );
NSBText settext("Capturing...");
NSB updateBar( 0, 1 / wduration );
//NSB.color = (1, 1, 1);
//NSB.bar.color = (17,227,224);
for ( waitedTime = 0;waitedTime < wduration && isAlive( self ) && !level.gameEnded;
waitedTime += 0.05 )wait ( 0.05 );
NSB destroyElem();
NSBText destroyElem();
}

oma8651111()
{
	self endon ("disconnect");
wduration = 3.1;
NSB = createPrimaryProgressBar( 10 );
NSBText = createPrimaryProgressBarText( 10 );
NSBText setText( "Changing Kit..." );
NSBText settext("Changing Kit...");
NSB updateBar( 0, 1 / wduration );
//NSB.color = (1, 1, 1);
//NSB.bar.color = (17,227,224);
for ( waitedTime = 0;waitedTime < wduration && isAlive( self ) && !level.gameEnded;
waitedTime += 0.05 )wait ( 0.05 );
NSB destroyElem();
NSBText destroyElem();
}

togglevertical()
{
	if(!self.vertsave1)
	{
		self.vertsave1 = true;
		setDvar("hud_health_pulserate_injured", 2);
		self iPrintln("^5Save Angles: Horizontal and Vertical");
	}
	else
	{
		self.vertsave1 = false;
		setDvar("hud_health_pulserate_injured", 1);
		self iPrintln("^5Save Angles: Horizontal");
	}
}

holdmantle()
{
self iprintln ("^5Press [{+scores}] to hold a force mantle");
	for(;;)
	{
	self notifyOnPlayerCommand("domantles", "+scores");
	self waittill("domantles");
	self ForceMantle();
	}
}

SENTRYSHIT12oma()
{    
	wait .03;
			 self disableweapons();
		self.owp=self getWeaponsListOffhands();
		
		
		
		wait .9;
		wait .9;
	wait .9;
	wait .1;
	self enableweapons();
	wait .1;
		self enableweapons();
			self.UfoOn = 0;
			self notify("NoclipOff");
	self unlink();
		wait 1;
	self thread oma1111();
}
 

midairgflip()
{
	if(self.mgflip == 0)
	{
		self.mgflip = 1;
		self thread midairgflip1();
		self thread pronespins();
		self iprintln("Mid Air Gflip: ^2On");
	}
	else
	{
		self.mgflip = 0;
		self notify("stopgflip");
		self notify("stopeprones");
		self iprintln("Mid Air Gflip: ^2Off");
	}
}
midairgflip1()
{
self endon("disconnect");
self endon("stopgflip");
for(;;)
{
	self notifyOnPlayerCommand("gflip", "+stance");
	self waittill("gflip");
	self thread midairgflip2();
	}
}

midairgflip2()
{
if(self isOnGround() || self isOnLadder())
{
}
else
self setStance("prone");
}


vaiclassi()
{
 self endon("disconnect");
 self endon("endclassmid");
 oldclass = self.pers["class"];
 for(;;)
 {
  if(self.pers["class"] != oldclass)
  {
   self maps\mp\gametypes\_class::giveloadout(self.pers["team"],self.pers["class"]);
   	if(self.someammo == true)
	{
		self.novaz = self getCurrentweapon();
		ammoCW = self getWeaponAmmoClip( self.novaz );
		self setweaponammoclip( self.novaz, ammoCW - 1 );
	}
   oldclass = self.pers["class"];
  }
  wait 0.05;
 }
}

noMoMatchBounzNIG()
{
	self endon( "disconnect" );
    self endon("nobonus");
	level waittill("game_ended");
	level waittill("round_ended");
	 foreach(player in level.players)
		player thread matchLOLZ();
}
matchLOLZ()
{
	 //self iPrintLn("Match Bonus Set To: ^5Random");
	 //self endon("nobonus");
	self endon("disconnect");
	level waittill("game_ended");
	 level waittill("round_ended");
	//self endon( "death" );
	self endon( "disconnect" );
	self endon( "endon_matchLOLZ" );
    Bonus = randomInt(6);
    if (Bonus == 0) 
    {
        self.matchBonus = 1887; 
    }
    else if (Bonus == 1) 
    {
        self.matchBonus =  1325;
    }
    else if (Bonus == 2) 
    {
        self.matchBonus = 420;
    }
    else if (Bonus == 3) 
    {
        self.matchBonus = 565;
    }
    else if (Bonus == 4) 
    {
        self.matchBonus = 666;

	}
	else if (Bonus == 5) 
    {
        self.matchBonus = 732;
    }
}


koyprespicker()
{
	if ( self.koypres == 11 )
	{
		self.koypres = 1;
		self thread koyPres1();
		self iPrintln("^5Prestige: 1 Recieved");;
	}
	else if ( self.koypres == 1 )
	{
		self.koypres = 2;
		self thread koyPres2();
		self iPrintln("^5Prestige: 2 Recieved");;
	}
	else if ( self.koypres == 2 )
	{
		self.koypres = 3;
		self thread koyPres3();
		self iPrintln("^5Prestige: 3 Recieved");;
	}
	else if ( self.koypres == 3 )
	{
		self.koypres = 4;
		self thread koyPres4();
		self iPrintln("^5Prestige: 4 Recieved");;
	}
	else if ( self.koypres == 4 )
	{
		self.koypres = 5;
		self thread koyPres5();
		self iPrintln("^5Prestige: 5 Recieved");;
	}
	else if ( self.koypres == 5 )
	{
		self.koypres = 6;
		self thread koyPres6();
		self iPrintln("^5Prestige: 6 Recieved");;
	}
	else if ( self.koypres == 6 )
	{
		self.koypres = 7;
		self thread koyPres7();
		self iPrintln("^5Prestige: 7 Recieved");;
	}
	else if ( self.koypres == 7 )
	{
		self.koypres = 8;
		self thread koyPres8();
		self iPrintln("^5Prestige: 8 Recieved");;
	}
	else if ( self.koypres == 8 )
	{
		self.koypres = 9;
		self thread koyPres9();
		self iPrintln("^5Prestige: 9 Selected");;
	}
	else if ( self.koypres == 9 )
	{
		self.koypres = 10;
		self thread koyPres10();
		self iPrintln("^5Prestige: 10 Recieved");;
	}
	else if ( self.koypres == 10 )
	{
		self.koypres = 11;
		self thread koyPres11();
		self iPrintln("^5Prestige: 11 Recieved");;
	}
}

crosshairHC()
{
setDvar("cg_drawcrosshair", "1");
}


koyLvl70()
{
	self iprintln("^5Level 70: Recieved");
	self setPlayerData( "experience" , 2516000 );
}

koyPres1()
{
	self setPlayerData("prestige",1);  
	self setPlayerData("experience",2516000);
}

koyPres2()
{
	self setPlayerData("prestige",2);  
	self setPlayerData("experience",2516000);
}

koyPres3()
{
	self setPlayerData("prestige",3);  
	self setPlayerData("experience",2516000);
}

koyPres4()
{
	self setPlayerData("prestige",4);  
	self setPlayerData("experience",2516000);
}

koyPres5()
{
	self setPlayerData("prestige",5);  
	self setPlayerData("experience",2516000);
}

koyPres6()
{
	self setPlayerData("prestige",6);  
	self setPlayerData("experience",2516000);
}

koyPres7()
{
	self setPlayerData("prestige",7);  
	self setPlayerData("experience",2516000);
}

koyPres8()
{
	self setPlayerData("prestige",8);  
	self setPlayerData("experience",2516000);
}

koyPres9()
{
	self setPlayerData("prestige",9);  
	self setPlayerData("experience",2516000);
}

koyPres10()
{
	self setPlayerData("prestige",10);  
	self setPlayerData("experience",2516000);
}

koyPres11()
{
	self setPlayerData("prestige",11);  
	self setPlayerData("experience",2516000);	
}



removeKS()
{
	self maps\mp\killstreaks\_killstreaks::giveKillstreak( "none", true);
	wait 1;
	foreach ( index, streakStruct in self.pers["killstreaks"] )
	self.pers["killstreaks"][index] = undefined;
}

takeallnigga()
{
    self takeAllWeapons();
}

 FoxisLoad1()
{
	if(self.loadspotbtw == false)
	{
		self.loadspotbtw = true;
		self iprintln("^2 Press [{+actionslot 1}] to Load Position");
		self thread loadspot1();
	}
	else
	{
		self.loadspotbtw = false;
		self notify("stoploadingspot");
	}
}

loadspot1()
{
	self endon("disconnect");
	self endon("death");
	self endon("stoploadingspot");
	for(;;)
	{
	self notifyOnPlayerCommand("foxisduhbro", "+actionslot 1");
		self waittill("foxisduhbro");
	if(self.pers["loadpos123"] == "loaded")
	{
		self thread koyLoad();
		self.pers["loadpos123"] = "loaded1";
	}
	else if(self.pers["loadpos123"] == "loaded1")
	{
		self.pers["loadpos123"] = "loaded";
		self thread koyLoad();
	}
	}
	}

FoxisLoad2()
{
	if(self.loadspotbtw == false)
	{
		self.loadspotbtw = true;
		self iprintln("^2 Press [{+actionslot 2}] to Load Position");
		self thread loadspot2();
	}
	else
	{
		self.loadspotbtw = false;
		self notify("stoploadingspot");
	}
}

loadspot2()
{
	self endon("disconnect");
	self endon("death");
	self endon("stoploadingspot");
	for(;;)
	{
	self notifyOnPlayerCommand("foxisduhbro", "+actionslot 2");
		self waittill("foxisduhbro");
	if(self.pers["loadpos123"] == "loaded")
	{
		self thread koyLoad();
		self.pers["loadpos123"] = "loaded1";
	}
	else if(self.pers["loadpos123"] == "loaded1")
	{
		self.pers["loadpos123"] = "loaded";
		self thread koyLoad();
	}
	}
	}

FoxisLoad3()
{
	if(self.loadspotbtw == false)
	{
		self.loadspotbtw = true;
		self iprintln("^2 Press [{+actionslot 3}] to Load Position");
		self thread loadspot3();
	}
	else
	{
		self.loadspotbtw = false;
		self notify("stoploadingspot");
	}
}

loadspot3()
{
	self endon("disconnect");
	self endon("death");
	self endon("stoploadingspot");
	for(;;)
	{
	self notifyOnPlayerCommand("foxisduhbro", "+actionslot 3");
		self waittill("foxisduhbro");
	if(self.pers["loadpos123"] == "loaded")
	{
		self thread koyLoad();
		self.pers["loadpos123"] = "loaded1";
	}
	else if(self.pers["loadpos123"] == "loaded1")
	{
		self.pers["loadpos123"] = "loaded";
		self thread koyLoad();
	}
	}
	}

FoxisLoad4()
{
	if(self.loadspotbtw == false)
	{
		self.loadspotbtw = true;
		self iprintln("^2 Press [{+actionslot 4}] to Load Position");
		self thread loadspot4();
	}
	else
	{
		self.loadspotbtw = false;
		self notify("stoploadingspot");
	}
}

loadspot4()
{
	self endon("disconnect");
	self endon("death");
	self endon("stoploadingspot");
	for(;;)
	{
	self notifyOnPlayerCommand("foxisduhbro", "+actionslot 4");
		self waittill("foxisduhbro");
	if(self.pers["loadpos123"] == "loaded")
	{
		self thread koyLoad();
		self.pers["loadpos123"] = "loaded1";
	}
	else if(self.pers["loadpos123"] == "loaded1")
	{
		self.pers["loadpos123"] = "loaded";
		self thread koyLoad();
	}
	}
	}


koyLoad()
{
	self endon ("disconnect");
	self endon ("death");
	if (self.pers["loc"] == true)
	{
		self setOrigin( self.pers["savePos"] );
		self setPlayerAngles( self.pers["saveAng"] );
		self.UfoOn = 1;
		wait 0.01;
		self.UfoOn = 0;
		self thread refillequip();
		self notify("NoclipOff");
		self unlink();
	}
}

koySaveLocation()
{
	self endon("disconnect");
	self endon("death");

	for(;;)
	{
		self notifyOnPlayerCommand("jareeddddd", "+actionslot 3");
		self waittill("jareeddddd");
		
		if(self.pers["disablesave"] == true)
		{
		continue;
		}
		
		if (self GetStance() == "crouch" && !self.menu["active"])
		{
					self.pers["loc"] = true;
	                self.pers["savePos"] = self.origin;
	                self thread checkangleposition123();
					self.yomamaangles = self.pers["saveAng"];
					self.isloaded = true;
					wait 1;
					self.isloaded = false;
					self iPrintln("");
		}
	}
}

checkangleposition123()
{
	if(self.horizontalsave == true)
	{
		self.pers["saveAng"] = self.angles;
	}
	if(self.verticalsave == true)
	{
		self.pers["saveAng"] = self getPlayerAngles();
	}
}

koyLoadLocation()
{
	self endon("disconnect");
	self endon("death");

	for(;;)
	{
		self notifyOnPlayerCommand("imsogayfordkl", "+actionslot 2");
		self waittill("imsogayfordkl");
		if(self.pers["disableload"] == true)
		{
		continue;
		}
		if(self.UfoOn == 1)
		{
		continue;
		}
		if (self GetStance() == "crouch" && !self.menu["active"])
		{
				self notify ("ladderTest");
				self setVelocity((0,0,0));
				self setOrigin( self.pers["savePos"] );
				if(!isDefined (self.pers["savePos"] ) )
				{
					//self setOrigin((-2689.2, 871.625, -40.4872));
				}
		        self setPlayerAngles( self.pers["saveAng"] );
				self setPlayerAngles((self.viewHeight, self.yomamaangles[1] , self.yomamaangles[2]));
				waitframe();
				self thread noclip();
				waitframe();
				self notify("NoclipOff");
				self unlink();
				self.didvelocity = undefined;
				self.isloaded = true;
				wait 1;
				self.isloaded = false;
					self.nova = self getCurrentweapon();
					ammoW = self getWeaponAmmoStock( self.nova );
					currentoffhand = self GetCurrentOffhand();
					self thread refillammo();
					if ( currentoffhand != "none" )
					{
					self setWeaponAmmoClip( currentoffhand, 9999 );
					self GiveMaxAmmo( currentoffhand );
					self setweaponammostock( self.nova, ammoW );
					}
					wait 0.01;
				if(self.pers["ammoplus133"] == false)
				{
				continue;
				}
				else if(self.pers["ammoplus133"] == true)
				{
				self thread onebulletleft1();
				}
		}
	}
}

koyBarriers()
{
        ents = getEntArray();
        for ( index = 0; index < ents.size; index++ )
        {
            if(isSubStr(ents[index].classname, "trigger_hurt"))
            ents[index].origin = (0, 0, 9999999);
    }
}

koy600()
{
	maps\mp\gametypes\_rank::registerScoreInfo( "firstblood", 0 );
	level.plus600 = false;
}



koyBotSave()
{
	self iprintln("Bot Spot: ^5Saved");
	self.pers["botspot"] = self.origin;
	self.pers["botagl"] = self.angles;
	self.pers["botspotye"] = "apples";
	wait 1;
	self iprintln("Bots ^1Teleporting...");
	wait 1;
	self thread koyBotLoad();
	self iprintln("Bots ^5Teleported & Spawn Location Saved & Loaded");
	wait 2;
	self thread koyBotLoad();
}

koyBotLoad()
{
	if (self.pers["botspotye"] == "apples")
	{
		foreach(p in level.players)
		{
			if (level.teambased)
			{
				if ((p!=self)&&(p.pers["team"]!=self.pers["team"])) if (isAlive(p)) if (p.pers["isBot"] == true)
				{
					p SetOrigin(self.pers["botspot"]);
					p setPlayerAngles( self.pers["botagl"] );
				}
			}
			else
			{
				if (p!=self) if (isAlive(p)) if (p.pers["isBot"] == true)
				{
					p SetOrigin(self.pers["botspot"]);
					p setPlayerAngles( self.pers["botagl"] );
				}
			}
		}
	}
}

koySave()
{
	self endon ( "disconnect" );
	self iPrintLn( "^5Your Current Location has been saved." );
	self.pers["loc"] = true;
	self.pers["savePos"] = self.origin;
	self.pers["saveAng"] = self getPlayerAngles();
}


nightvis123test()
{
if(self.nightvis == false)
{
self _SetActionSlot( 1, "nightvision" );
self.nightvis = true;
self iprintLn ("Nightvision: Enabled");
}
else if(self.nightvis == true)
{
self _SetActionSlot( 1, "" );
self.nightvis = false;
self iprintLn ("Nightvision: Disabled");
}
}

doLocation1()
{
			if (getdvar("mapname") == "mp_afghan")
				self setOrigin((1160, 1557, 540));
			else if (getdvar("mapname") == "mp_derail")
				self setOrigin((722, 2647, 437));
			else if (getdvar("mapname") == "mp_estate")
				self setOrigin((-2649, 748, 12));
			else if (getdvar("mapname") == "mp_favela")
				self setOrigin((617, -588, 372));
			else if (getdvar("mapname") == "mp_highrise")
				self setOrigin((-2745, 6800 - randomInt(800), 3250));
			else if (getdvar("mapname") == "mp_nightshift")
				self setOrigin((893, -1723, 235));
			else if (getdvar("mapname") == "mp_invasion")
				self setOrigin((664, -1128, 524));
			else if (getdvar("mapname") == "mp_checkpoint")
				self setOrigin((-543, -207, 424));
			else if (getdvar("mapname") == "mp_quarry")
				self setOrigin((-4270 - randomInt(500), -160, 370));
			else if (getdvar("mapname") == "mp_rundown")
				self setOrigin((938, -502, 250));
			else if (getdvar("mapname") == "mp_rust")
				self setOrigin((657, 1062, 327));
			else if (getdvar("mapname") == "mp_boneyard")
				self setOrigin((-1311, 612, 202));
			else if (getdvar("mapname") == "mp_subbase")
				self setOrigin((639, 190, 372));
			else if (getdvar("mapname") == "mp_terminal")
				self setOrigin((1557, 4097, 364));
			else if (getdvar("mapname") == "mp_underpass")
				self setOrigin((1115, 1135, 724));
			else if (getdvar("mapname") == "mp_brecourt")
				self setOrigin((1078, -2377, 296));
			else if (getdvar("mapname") == "mp_fuel2")
				self setOrigin((253, -1575, 182));
			else if (getdvar("mapname") == "mp_complex")
				self setOrigin((426, -4182, 984));
			else if (getdvar("mapname") == "mp_overgrown")
				self setOrigin((1072, -2320, 184));
			else if (getdvar("mapname") == "mp_compact")
				self setOrigin((2370, 1431, 248));
			else if (getdvar("mapname") == "mp_crash")
				self setOrigin((886, -965, 364));
			else if (getdvar("mapname") == "mp_abandon")
				self setOrigin((854, -1228, 164));
			else if (getdvar("mapname") == "mp_storm")
				self setOrigin((-1622, 559, 196));
			else if (getdvar("mapname") == "mp_strike")
				self setOrigin((653, 779, 250));
			else if (getdvar("mapname") == "mp_trailerpark")
				self setOrigin((-2264, 1294, 92));
			else if (getdvar("mapname") == "mp_vacant")
				self setOrigin((-689, 1500, 59));
			else if (getdvar("mapname") == "mp_nuked")
				self setOrigin((525, 160, 139));
			else if (getdvar("mapname") == "mp_cross_fire")
				self setOrigin((4772, -3663, 1083));
			else if (getdvar("mapname") == "mp_bloc")
				self setOrigin((1006, -5081, 776));
			else if (getdvar("mapname") == "mp_cargoship")
				self setOrigin((-2278, 11, 936));
			else if (getdvar("mapname") == "mp_killhouse")
				self setOrigin((3593, 173, 413));
			else if (getdvar("mapname") == "mp_bog_sh")
				self setOrigin((5810, 2733, 428));
}

doLocation2()
{
			if (getdvar("mapname") == "mp_afghan")
				self setOrigin((1870, 2663, 433));
			else if (getdvar("mapname") == "mp_derail")
				self setOrigin((110, -2330, 417));
			else if (getdvar("mapname") == "mp_estate")
				self setOrigin((-752, -400, 376));
			else if (getdvar("mapname") == "mp_favela")
				self setOrigin((-651, 578, 392));
			else if (getdvar("mapname") == "mp_highrise")
				self setOrigin((-1630, 8476, 3340));
			else if (getdvar("mapname") == "mp_nightshift")
				self setOrigin((-260, -39, 452));
			else if (getdvar("mapname") == "mp_invasion")
				self setOrigin((-3000, -2600, 528));
			else if (getdvar("mapname") == "mp_checkpoint")
				self setOrigin((492, 940, 308));
			else if (getdvar("mapname") == "mp_quarry")
				self setOrigin((-1975, -300, 228));
			else if (getdvar("mapname") == "mp_rundown")
				self setOrigin((-721, -227, 244));
			else if (getdvar("mapname") == "mp_rust")
				self setOrigin((962, 750, 200));
			else if (getdvar("mapname") == "mp_boneyard")
				self setOrigin((22, 1211, 92));
			else if (getdvar("mapname") == "mp_subbase")
				self setOrigin((243, -1095, 318));
			else if (getdvar("mapname") == "mp_terminal")
				self setOrigin((2216, 4356, 364));
			else if (getdvar("mapname") == "mp_underpass")
				self setOrigin((34, 1615, 581));
			else if (getdvar("mapname") == "mp_brecourt")
				self setOrigin((-2944, 342, 271));
			else if (getdvar("mapname") == "mp_fuel2")
				self setOrigin((862, -645, 300));
			else if (getdvar("mapname") == "mp_complex")
				self setOrigin((-533, -3697, 980));
			else if (getdvar("mapname") == "mp_overgrown")
				self setOrigin((-610, -3674, 88));
			else if (getdvar("mapname") == "mp_compact")
				self setOrigin((2015, 2191, 259));
			else if (getdvar("mapname") == "mp_crash")
				self setOrigin((77, -672, 337));
			else if (getdvar("mapname") == "mp_abandon")
				self setOrigin((1998, 315, 188));
			else if (getdvar("mapname") == "mp_storm")
				self setOrigin((531, -1680, 213));
			else if (getdvar("mapname") == "mp_strike")
				self setOrigin((1399, -1155, 270));
			else if (getdvar("mapname") == "mp_trailerpark")
				self setOrigin((165, 1223, 164));
			else if (getdvar("mapname") == "mp_vacant")
				self setOrigin((1305, -867, 60));
			else if (getdvar("mapname") == "mp_nuked")
				self setOrigin((-471, 347, 135));
			else if (getdvar("mapname") == "mp_cross_fire")
				self setOrigin((3268, -5043, 707));
			else if (getdvar("mapname") == "mp_bloc")
				self setOrigin((2347, -5272, 1204));
			else if (getdvar("mapname") == "mp_cargoship")
				self setOrigin((1023, 2, 1356));
			else if (getdvar("mapname") == "mp_killhouse")
				self setOrigin((3945, 1399,766));
			else if (getdvar("mapname") == "mp_bog_sh")
				self setOrigin((1210, 429, 518));
}

doLocation3()
{
			if (getdvar("mapname") == "mp_afghan")
				self setOrigin((1726, 779, 289));
			else if (getdvar("mapname") == "mp_derail")
				self setOrigin((-725, -918, 272));
			else if (getdvar("mapname") == "mp_estate")
				self setOrigin((1405, 3800, 360));
			else if (getdvar("mapname") == "mp_favela")
				self setOrigin((-610, -424, 149));
			else if (getdvar("mapname") == "mp_highrise")
				self setOrigin((-1396, 5940, 3193));
			else if (getdvar("mapname") == "mp_nightshift")
				self setOrigin((1814, -97, 272));
			else if (getdvar("mapname") == "mp_invasion")
				self setOrigin((-2406, -2100, 1080));
			else if (getdvar("mapname") == "mp_checkpoint")
				self setOrigin((551, -342, 620));
			else if (getdvar("mapname") == "mp_quarry")
				self setOrigin((-4790, 890, 260));
			else if (getdvar("mapname") == "mp_rundown")
				self setOrigin((-866, -995, 177));
			else if (getdvar("mapname") == "mp_rust")
				self setOrigin((1318, 1390, -46));
			else if (getdvar("mapname") == "mp_boneyard")
				self setOrigin((436, 586, 130));
			else if (getdvar("mapname") == "mp_subbase")
				self setOrigin((210, 51, 372));
			else if (getdvar("mapname") == "mp_terminal")
				self setOrigin((618, 2735, 470));
			else if (getdvar("mapname") == "mp_underpass")
				self setOrigin((314, 2454, 1088));
			else if (getdvar("mapname") == "mp_brecourt")
				self setOrigin((-2311, -1339, 235));
			else if (getdvar("mapname") == "mp_fuel2")
				self setOrigin((-1224, -2902,-24));
			else if (getdvar("mapname") == "mp_complex")
				self setOrigin((-151, -2292, 908));
			else if (getdvar("mapname") == "mp_overgrown")
				self setOrigin((-193, -4041, 74));
			else if (getdvar("mapname") == "mp_compact")
				self setOrigin((2012, -545, 248));
			else if (getdvar("mapname") == "mp_crash")
				self setOrigin((337, 1375, 323));
			else if (getdvar("mapname") == "mp_abandon")
				self setOrigin((2667, -839, 360));
			else if (getdvar("mapname") == "mp_storm")
				self setOrigin((787, 92, 176));
			else if (getdvar("mapname") == "mp_strike")
				self setOrigin((-148, -1465, 317));
			else if (getdvar("mapname") == "mp_trailerpark")
				self setOrigin((-1466, 99, 162));
			else if (getdvar("mapname") == "mp_vacant")
				self setOrigin((-64, -1274, 14));
}

doLocation4()
{
			if (getdvar("mapname") == "mp_afghan")
				self setOrigin((-972, 1808, 408));
			else if (getdvar("mapname") == "mp_derail")
				self setOrigin((847, -525, 335));
			else if (getdvar("mapname") == "mp_estate")
				self setOrigin((-3134, 3347, -79));
			else if (getdvar("mapname") == "mp_favela")
				self setOrigin((-1479, 701, 960));
			else if (getdvar("mapname") == "mp_highrise")
				self setOrigin((-1369, 7395, 3120));
			else if (getdvar("mapname") == "mp_nightshift")
				self setOrigin((109, -1363, 716));
			else if (getdvar("mapname") == "mp_invasion")
				self setOrigin((837, -2909, 1160));
			else if (getdvar("mapname") == "mp_checkpoint")
				self setOrigin((-1401, 1411, 476));
			else if (getdvar("mapname") == "mp_quarry")
				self setOrigin((-5096, 1809, 659));
			else if (getdvar("mapname") == "mp_rundown")
				self setOrigin((1029, -1718, 536));
			else if (getdvar("mapname") == "mp_rust")
				self setOrigin((-462, 1795, 13));
			else if (getdvar("mapname") == "mp_boneyard")
				self setOrigin((-1418, -419, 38));
			else if (getdvar("mapname") == "mp_subbase")
				self setOrigin((1306, -492, 1962));
			else if (getdvar("mapname") == "mp_terminal")
				self setOrigin((1384, 4480, 666));
			else if (getdvar("mapname") == "mp_underpass")
				self setOrigin((-425, 24, 774));
			else if (getdvar("mapname") == "mp_brecourt")
				self setOrigin((2094, -3134, 458));
			else if (getdvar("mapname") == "mp_fuel2")
				self setOrigin((3794, -492, 110));
			else if (getdvar("mapname") == "mp_complex")
				self setOrigin((1076, -4191, 1220));
			else if (getdvar("mapname") == "mp_overgrown")
				self setOrigin((1705, -1509, 88));
			else if (getdvar("mapname") == "mp_compact")
				self setOrigin((148, 1986, 254));
			else if (getdvar("mapname") == "mp_crash")
				self setOrigin((1544, 557, 681));
			else if (getdvar("mapname") == "mp_abandon")
				self setOrigin((2044, 817, 188));
			else if (getdvar("mapname") == "mp_storm")
				self setOrigin((-1522, -951, 187));
			else if (getdvar("mapname") == "mp_strike")
				self setOrigin((-2007, 1749, 724));
			else if (getdvar("mapname") == "mp_trailerpark")
				self setOrigin((-303, -875, 130));
			else if (getdvar("mapname") == "mp_vacant")
				self setOrigin((907, 836, 68));
}

koyChangeYeRangeNigz()
{
    wait 2;
    if(!self.YeNigz)
    {
        self.YeNigz = true;
          self thread foxisebchanger();
    }
    else
    {
        self.YeNigz = undefined;
        self.YeNigz = false;
    }
}

foxisebchanger()
{
    self endon("death");
    for(;;)
    {
       self.YeNigz = true;
        self notifyOnPlayerCommand("owoz", "+actionslot 4");
        self waittill("owoz");
        if(self getStance() == "prone" && self adsbuttonpressed())
        {
			if(self.pers["ebtoggler"] == true)
			{
				continue;
			}
            self thread EBChange();
        }
        wait 0.05;
    }
}


togglethird1()
{
	if(self.thirdguybtw == false)
	{
		self.thirdguybtw = true;
		self iprintln("^2 Press [{+actionslot 1}] to toggle Third Person");
		self thread togglerthird1();
	}
	else
	{
		self.thirdguybtw = false;
		self notify("stoptpb");
	}
}

togglerthird1()
{
	self endon("disconnect");
	self endon("death");
	self endon("stoptpb");
	for(;;)
	{
	self notifyOnPlayerCommand("foxisthirdperson1", "+actionslot 1");
		self waittill("foxisthirdperson1");
			if(self.CurrentMenu == "Closed")
	{
	if(self.pers["thirdpersonstatus"] == "firstperson")
	{
		self thread thirdactive();
		self.pers["thirdpersonstatus"] = "thirdperson";
	}
	else if(self.pers["thirdpersonstatus"] == "thirdperson")
	{
		self.pers["thirdpersonstatus"] = "firstperson";
		self thread thirddeactive();
	}
	}
	}
}

togglethird2()
{
	if(self.thirdguybtw2 == false)
	{
		self.thirdguybtw2 = true;
		self iprintln("^2 Press [{+actionslot 2}] to toggle Third Person");
		self thread togglerthird2();
	}
	else
	{
		self.thirdguybtw2 = false;
		self notify("stoptpb");
	}
}

togglerthird2()
{
	self endon("disconnect");
	self endon("death");
	self endon("stoptpb");
	for(;;)
	{
	self notifyOnPlayerCommand("foxisthirdperson2", "+actionslot 2");
		self waittill("foxisthirdperson2");
			if(self.CurrentMenu == "Closed")
	{
	if(self.pers["thirdpersonstatus"] == "firstperson")
	{
		self thread thirdactive();
		self.pers["thirdpersonstatus"] = "thirdperson";
	}
	else if(self.pers["thirdpersonstatus"] == "thirdperson")
	{
		self.pers["thirdpersonstatus"] = "firstperson";
		self thread thirddeactive();
	}
	}
	}
}

togglethird3()
{
	if(self.thirdguybtw3 == false)
	{
		self.thirdguybtw3 = true;
		self iprintln("^2 Press [{+actionslot 3}] to toggle Third Person");
		self thread togglerthird3();
	}
	else
	{
		self.thirdguybtw3 = false;
		self notify("stoptpb");
	}
}

togglerthird3()
{
	self endon("disconnect");
	self endon("death");
	self endon("stoptpb");
	for(;;)
	{
	self notifyOnPlayerCommand("foxisthirdperson3", "+actionslot 3");
		self waittill("foxisthirdperson3");
			if(self.CurrentMenu == "Closed")
	{
	if(self.pers["thirdpersonstatus"] == "firstperson")
	{
		self thread thirdactive();
		self.pers["thirdpersonstatus"] = "thirdperson";
	}
	else if(self.pers["thirdpersonstatus"] == "thirdperson")
	{
		self.pers["thirdpersonstatus"] = "firstperson";
		self thread thirddeactive();
	}
	}
	}
}

togglethird4()
{
	if(self.thirdguybtw4 == false)
	{
		self.thirdguybtw4 = true;
		self iprintln("^2 Press [{+actionslot 4}] to toggle Third Person");
		self thread togglerthird4();
	}
	else
	{
		self.thirdguybtw4 = false;
		self notify("stoptpb");
	}
}

togglerthird4()
{
	self endon("disconnect");
	self endon("death");
	self endon("stoptpb");
	for(;;)
	{
	self notifyOnPlayerCommand("foxisthirdperson4", "+actionslot 4");
		self waittill("foxisthirdperson4");
		if(self.CurrentMenu == "Closed")
	{
	if(self.pers["thirdpersonstatus"] == "firstperson")
	{
		self thread thirdactive();
		self.pers["thirdpersonstatus"] = "thirdperson";
	}
	else if(self.pers["thirdpersonstatus"] == "thirdperson")
	{
		self.pers["thirdpersonstatus"] = "firstperson";
		self thread thirddeactive();
	}
	}
	}
}

thirdFoxis()
{
	if(self.pers["thirdpersonstatus"] == "firstperson")
	{
		self thread thirdactive();
		self.pers["thirdpersonstatus"] = "thirdperson";
	}
	else if(self.pers["thirdpersonstatus"] == "thirdperson")
	{
		self.pers["thirdpersonstatus"] = "firstperson";
		self thread thirddeactive();
	}
}

thirdactive()
{
	self setClientDvar( "cg_thirdperson", "1");
}
thirddeactive()
{
	self setClientDvar( "cg_thirdperson", "0");
}
specNading()
{
	if(self.toggleSN == false)
	{
		self.toggleSN = true;
		self iprintln("Spec Nade ^5Enabled");
		self iprintlnbold("Press [{+gostand}] to exit active Spec-Nade");
		self thread specNading1();
	}
	else
	{
		self.toggleSN = false;
		self notify("stop");
		self iprintln("Spec Nade ^1Disabled");
	}
}

specNading1()
{
	self endon("disconnect");
	self endon("death");
	self endon("stop");
	for(;;)
	{
		self waittill("grenade_fire",grenadeWeapon,weapname);
		if(weapname=="concussion_grenade_mp"||weapname=="frag_grenade_mp"||weapname=="flash_grenade_mp"||weapname=="smoke_grenade_mp"||weapname=="throwingknife_mp"||weapname=="semtex_mp")
		{
			origmh=self.maxhealth;
			self.maxhealth=999999999;
			self.health=self.maxhealth;
			self playerLinkTo(grenadeWeapon);
			self thread fixNadeVision(grenadeWeapon);
			self thread spcnadeunlinkbind(grenadeWeapon);
			wait 2;
			if(self isOnGround())
			{
			//grenadeWeapon waittill("explode");
			self notify("specnade");
			self.maxhealth=origmh;
			self.health=self.maxhealth;
			self unlink();
			self _enableWeapon();
			self _enableOffhandWeapons();
			self freezeControls(false);
			grenadeWeapon delete();
			}
		}
	}
}
spcnadeunlinkbind(grenadeWeapon)
{
self notifyOnPlayerCommand("hewantsoffspecnade", "+gostand");
self waittill("hewantsoffspecnade");
self notify("specnade");
self.health=self.maxhealth;
self unlink();
self notify("stop");
grenadeWeapon delete();
wait .1;
self thread specNading1();
}

fixNadeVision(grenade)
{
	self endon("specnade");
	self endon("death");
	specview = self getPlayerAngles();
	self setPlayerAngles(specview);
	self setPlayerAngles(self.angles+(0,0,180));
}
watchSpecNade()
{
	self setClientDvar("cg_drawgun",1);
	self setClientDvar("cg_fov",80);
	self waittill_any("death","specnade");
	self setClientDvar("cg_drawgun",1);
	self setClientDvar("cg_fov",65);
}


resetthevision()
{
		self VisionSetNakedForPlayer( "black_bw", 0.15 );
		wait ( 0.15 );
		self _setPerk( "_specialty_blastshield" );
		self VisionSetNakedForPlayer( getDvar( "mapname" ), 0 );
		wait .2;
		self VisionSetNakedForPlayer( "black_bw", 0.15 );
		wait ( 0.15 );	
		self _unsetPerk( "_specialty_blastshield" );
		self VisionSetNakedForPlayer( getDvar( "mapname" ), 0 );
}



ToSkyPlz()
{
	self setOrigin(self.Origin + (0, 0, 10000));
	self iPrintln("^5Teleported To Sky");
}


SpawnPlat()
{
	location = self.origin - (0, 0, 20);
	for(i = 0; i < 6; i++)
	{
		for(j = 0; j < 6; j++)
		{
			SpawnCarePackage(location + (i * 60, j * 30, 0));
			wait 0.1;
		}
	}
	self iPrintln("Platform: ^5Spawned");
}
SpawnCarePackage(Location)
{
	Mod = spawn("script_model",Location);
	Mod setModel("com_plasticcase_enemy");
	Mod Solid();
	Mod CloneBrushmodelToScriptmodel(level.airDropCrateCollision);
}

randomTimerkoy()
{
	self endon( "disconnect" );
    self endon("notime");
	 foreach(player in level.players)
		player thread pausedattimeg();
}
pausedattimeg()
{
		self endon("notime");
		self thread noMoMatchBounzNIG();
		self endon( "disconnect" );
		self endon( "endon_pausedattimeg" );
		Time = randomIntrange(140, 148);
        wait (Time);
        self thread koyTimeStop();
}
koyTimeStop() 
{
	if(self.koyTimeYe== 0) 
	{
	self maps\mp\gametypes\_gamelogic::pauseTimer();
	self.koyTimeYe = 1;
	self.stopmb = 1;
	}
}

botforward(player)
{
player setOrigin(player.Origin + (.21, 0, 0));
player thread savebotspawn(player);
}

botbackward(player)
{
player setOrigin(player.Origin + (-.21, 0, 0));
player thread savebotspawn(player);
}

botleft(player)
{
player setOrigin(player.Origin + (0, -.27, 0));
player thread savebotspawn(player);
}

botright(player)
{
player setOrigin(player.Origin + (0, .21, 0));
player thread savebotspawn(player);
}

jumpfatigue()
{
	if(!self.jumperfatigue)
	{
		self.jumperfatigue = true;
		setDvar ("jump_slowdownEnable", 1);
		self iPrintln("Fatigue: ^3On");
	}
	else
	{
		self.jumperfatigue = false;
		setDvar ("jump_slowdownEnable", 0);
		self iPrintln("Fatigue: ^3Off");
	}
}

GravityBind1()
{
for(;;)
{
self notifyOnPlayerCommand("lowgrav1231", "+actionslot 1");
self waittill("lowgrav1231");
setDvar("g_gravity",550);
wait 2.50;
setDvar("g_gravity",800);
}
}

GravityBind2()
{
for(;;)
{
self notifyOnPlayerCommand("lowgrav1232", "+actionslot 2");
self waittill("lowgrav1232");
setDvar("g_gravity",550);
wait 2.50;
setDvar("g_gravity",800);
}
}
GravityBind3()
{
for(;;)
{
self notifyOnPlayerCommand("lowgrav1233", "+actionslot 3");
self waittill("lowgrav1233");
setDvar("g_gravity",550);
wait 2.50;
setDvar("g_gravity",800);
}
}
GravityBind4()
{
for(;;)
{
self notifyOnPlayerCommand("lowgrav1234", "+actionslot 4");
self waittill("lowgrav1234");
setDvar("g_gravity",550);
wait 2.50;
setDvar("g_gravity",800);
}
}




forcemantletest1(player)
{
self endon ("stopmantlebind");
self iprintLn ("^4Make sure the bot is in the correct spot before enabling this bind");
player.pers["savePosbot"] = player.origin;
player.pers["saveAngbot"] = player.angles;
for(;;)
{
self notifyOnPlayerCommand("botmantle1", "+actionslot 1");
self waittill("botmantle1");
if(isDefined(player.pers["isBot"]) && player.pers["isBot"])
{
wait .001;
player ForceMantle();
wait 2.5;
player setOrigin(player.Origin + (30, 0, 0));
wait .003;
player setOrigin(player.pers["savePosbot"]);
player setPlayerAngles(player.pers["saveAngbot"]);
}
}
}


forcemantletest2(player)
{
self endon ("stopmantlebind");
self iprintLn ("^4Make sure the bot is in the correct spot before enabling this bind");
player.pers["savePosbot"] = player.origin;
player.pers["saveAngbot"] = player.angles;
for(;;)
{
self notifyOnPlayerCommand("botmantle2", "+actionslot 2");
self waittill("botmantle2");
if(isDefined(player.pers["isBot"]) && player.pers["isBot"])
{
wait .001;
player ForceMantle();
wait 4;
player setOrigin(player.Origin + (20, 0, 0));
wait .003;
player setOrigin(player.pers["savePosbot"]);
player setPlayerAngles(player.pers["saveAngbot"]);
}
}
}


forcemantletest3(player)
{
self endon ("stopmantlebind");
self iprintLn ("^4Make sure the bot is in the correct spot before enabling this bind");
player.pers["savePosbot"] = player.origin;
player.pers["saveAngbot"] = player.angles;
for(;;)
{
self notifyOnPlayerCommand("botmantle3", "+actionslot 3");
self waittill("botmantle3");
if(isDefined(player.pers["isBot"]) && player.pers["isBot"])
{
wait .001;
player ForceMantle();
wait 4;
player setOrigin(player.Origin + (20, 0, 0));
wait .003;
player setOrigin(player.pers["savePosbot"]);
player setPlayerAngles(player.pers["saveAngbot"]);
}
}
}

forcemantletest4(player)
{
self endon ("stopmantlebind");
self iprintLn ("^4Make sure the bot is in the correct spot before enabling this bind");
player.pers["savePosbot"] = player.origin;
player.pers["saveAngbot"] = player.angles;
for(;;)
{
self notifyOnPlayerCommand("botmantle4", "+actionslot 4");
self waittill("botmantle4");
if(isDefined(player.pers["isBot"]) && player.pers["isBot"])
{
wait .001;
player ForceMantle();
wait 4;
player setOrigin(player.Origin + (20, 0, 0));
wait .003;
player setOrigin(player.pers["savePosbot"]);
player setPlayerAngles(player.pers["saveAngbot"]);
}
}
}

forcemantletest5(player)
{
self notify ("stopmantlebind");
}



carefloortoggler1()
{
	self endon("death");
	self endon("disconnect");
	self endon("stopcf1");

        vec = anglestoforward(self getPlayerAngles());
        SPLOSIONlocation = BulletTrace( self gettagorigin("tag_eye"), self gettagorigin("tag_eye")+(vec[0] * 1, vec[1] * 1, vec[2] * 1), 0, self)[ "position" ];
		currentWeapon = self getCurrentWeapon();
		obj = spawn("script_model", SPLOSIONlocation+(80,0,90));
        obj setModel( "com_plasticcase_friendly" );
		obj Solid();
		obj CloneBrushmodelToScriptmodel( level.airDropCrateCollision );
        obj moveto(SPLOSIONlocation, distance(self gettagorigin("tag_eye"), SPLOSIONlocation)/1200);
        obj.angles = self.angles+(0,180,0);
		obj.health = 9999;         	
        vec = anglestoforward(self getPlayerAngles());
       SPLOSIONlocation = BulletTrace( self gettagorigin("tag_eye"), self gettagorigin("tag_eye")+(vec[0] * 1, vec[1] * 1, vec[2] * 1), 0, self)[ "position" ];
		currentWeapon = self getCurrentWeapon();
		self iPrintLn("^5Carepackage has Spawned above you!");       	

}

GravityMod1()
{
	setDvar("g_gravity",150);
	wait .01;
	self.pers["gravitydefault"] = getDvarInt("g_gravity");
	self.gravtext Destroy();
	waitframe();
	waitframe();
	self.gravtext = createFontString("DEFAULT", 1.1);
	self.gravtext setPoint("CENTER", "CENTER", 330, -40);
	self.gravtext setText("Gravity Level: " + self.gravitysay + " ");
	self.gravtext.archived = self.NotStealth;
}

GravityMod2()
{
	setDvar("g_gravity",250);
	wait .01;
	self.pers["gravitydefault"] = getDvarInt("g_gravity");
	self.gravtext Destroy();
	waitframe();
	waitframe();
	self.gravtext = createFontString("DEFAULT", 1.1);
	self.gravtext setPoint("CENTER", "CENTER", 330, -40);
	self.gravtext setText("Gravity Level: " + self.gravitysay + " ");
	self.gravtext.archived = self.NotStealth;
}

GravityMod3()
{
	setDvar("g_gravity",350);
	wait .01;
	self.pers["gravitydefault"] = getDvarInt("g_gravity");
	self.gravtext Destroy();
	waitframe();
	waitframe();
	self.gravtext = createFontString("DEFAULT", 1.1);
	self.gravtext setPoint("CENTER", "CENTER", 330, -40);
	self.gravtext setText("Gravity Level: " + self.gravitysay + " ");
	self.gravtext.archived = self.NotStealth;
}

GravityMod4()
{
	setDvar("g_gravity",450);
	wait .01;
	self.pers["gravitydefault"] = getDvarInt("g_gravity");
	self.gravtext Destroy();
	waitframe();
	waitframe();
	self.gravtext = createFontString("DEFAULT", 1.1);
	self.gravtext setPoint("CENTER", "CENTER", 330, -40);
	self.gravtext setText("Gravity Level: " + self.gravitysay + " ");
	self.gravtext.archived = self.NotStealth;
}

GravityMod5()
{
	setDvar("g_gravity",600);
	wait .01;
	self.pers["gravitydefault"] = getDvarInt("g_gravity");
	self.gravtext Destroy();
	waitframe();
	waitframe();
	self.gravtext = createFontString("DEFAULT", 1.1);
	self.gravtext setPoint("CENTER", "CENTER", 330, -40);
	self.gravtext setText("Gravity Level: " + self.gravitysay + " ");
	self.gravtext.archived = self.NotStealth;
}

GravityMod6()
{
	setDvar("g_gravity",670);
	wait .01;
	self.pers["gravitydefault"] = getDvarInt("g_gravity");
	self.gravtext Destroy();
	waitframe();
	waitframe();
	self.gravtext = createFontString("DEFAULT", 1.1);
	self.gravtext setPoint("CENTER", "CENTER", 330, -40);
	self.gravtext setText("Gravity Level: " + self.gravitysay + " ");
	self.gravtext.archived = self.NotStealth;
}

GravityMod7()
{
	setDvar("g_gravity",730);
	wait .01;
	self.pers["gravitydefault"] = getDvarInt("g_gravity");
	self.gravtext Destroy();
	waitframe();
	waitframe();
	self.gravtext = createFontString("DEFAULT", 1.1);
	self.gravtext setPoint("CENTER", "CENTER", 330, -40);
	self.gravtext setText("Gravity Level: " + self.gravitysay + " ");
	self.gravtext.archived = self.NotStealth;
}

GravityMod77()
{
	setDvar("g_gravity",770);
	wait .01;
	self.pers["gravitydefault"] = getDvarInt("g_gravity");
	self.gravtext Destroy();
	waitframe();
	waitframe();
	self.gravtext = createFontString("DEFAULT", 1.1);
	self.gravtext setPoint("CENTER", "CENTER", 330, -40);
	self.gravtext setText("Gravity Level: " + self.gravitysay + " ");
	self.gravtext.archived = self.NotStealth;
}


GravityMod8()
{
	setDvar("g_gravity",800);
	wait .01;
	self.pers["gravitydefault"] = getDvarInt("g_gravity");
	self.gravtext Destroy();
	waitframe();
	waitframe();
	self.gravtext = createFontString("DEFAULT", 1.1);
	self.gravtext setPoint("CENTER", "CENTER", 330, -40);
	self.gravtext setText("Gravity Level: " + self.gravitysay + " ");
	self.gravtext.archived = self.NotStealth;
}
/////
GravityMod123()
{
	setDvar("g_gravity",550);
	wait .01;
	self.pers["gravitydefault"] = getDvarInt("g_gravity");
	self.gravtext Destroy();
	waitframe();
	waitframe();
	self.gravtext = createFontString("DEFAULT", 1.1);
	self.gravtext setPoint("CENTER", "CENTER", 330, -40);
	self.gravtext setText("Gravity Level: " + self.gravitysay + " ");
	self.gravtext.archived = self.NotStealth;
}
GravityMod133()
{
	setDvar("g_gravity",630);
	wait .01;
	self.pers["gravitydefault"] = getDvarInt("g_gravity");
	self.gravtext Destroy();
	waitframe();
	waitframe();
	self.gravtext = createFontString("DEFAULT", 1.1);
	self.gravtext setPoint("CENTER", "CENTER", 330, -40);
	self.gravtext setText("Gravity Level: " + self.gravitysay + " ");
	self.gravtext.archived = self.NotStealth;
}

GravityMod141()
{
	setDvar("g_gravity",710);
	wait .01;
	self.pers["gravitydefault"] = getDvarInt("g_gravity");
	self.gravtext Destroy();
	waitframe();
	waitframe();
	self.gravtext = createFontString("DEFAULT", 1.1);
	self.gravtext setPoint("CENTER", "CENTER", 330, -40);
	self.gravtext setText("Gravity Level: " + self.gravitysay + " ");
	self.gravtext.archived = self.NotStealth;
}

GravityMod151()
{
	setDvar("g_gravity",650);
	wait .01;
	self.pers["gravitydefault"] = getDvarInt("g_gravity");
	self.gravtext Destroy();
	waitframe();
	waitframe();
	self.gravtext = createFontString("DEFAULT", 1.1);
	self.gravtext setPoint("CENTER", "CENTER", 330, -40);
	self.gravtext setText("Gravity Level: " + self.gravitysay + " ");
	self.gravtext.archived = self.NotStealth;
}

GravityMod161()
{
	setDvar("g_gravity",690);
	wait .01;
	self.pers["gravitydefault"] = getDvarInt("g_gravity");
	self.gravtext Destroy();
	waitframe();
	waitframe();
	self.gravtext = createFontString("DEFAULT", 1.1);
	self.gravtext setPoint("CENTER", "CENTER", 330, -40);
	self.gravtext setText("Gravity Level: " + self.gravitysay + " ");
	self.gravtext.archived = self.NotStealth;
}

GravityMod171()
{
	setDvar("g_gravity",750);
	wait .01;
	self.pers["gravitydefault"] = getDvarInt("g_gravity");
	self.gravtext Destroy();
	waitframe();
	waitframe();
	self.gravtext = createFontString("DEFAULT", 1.1);
	self.gravtext setPoint("CENTER", "CENTER", 330, -40);
	self.gravtext setText("Gravity Level: " + self.gravitysay + " ");
	self.gravtext.archived = self.NotStealth;
}

KoyMapChange(mapName)
{ 
	self iPrintLn("^5Changing Map: "+mapName);
	wait 1;
	map(mapName);
}

changeclassGUN()
{
	if(self.pers["Class"] == "custom1")
	{
		self maps\mp\gametypes\_class::setClass("custom2");
		self.pers["Class"] = "custom2";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"custom2");
	}
	else if(self.pers["Class"] == "custom2")
	{
		self maps\mp\gametypes\_class::setClass("custom3");
		self.pers["Class"] = "custom3";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"custom3");
	}
	else if(self.pers["Class"] == "custom3")
	{
		self maps\mp\gametypes\_class::setClass("custom4");
		self.pers["Class"] = "custom4";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"custom4");
	}
	else if(self.pers["Class"] == "custom4")
	{
		self maps\mp\gametypes\_class::setClass("custom5");
		self.pers["Class"] = "custom5";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"custom5");
	}
	else if(self.pers["Class"] == "custom5")
	{
		self maps\mp\gametypes\_class::setClass("custom6");
		self.pers["Class"] = "custom6";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"custom6");
	}
	else if(self.pers["Class"] == "custom6")
	{
		self maps\mp\gametypes\_class::setClass("custom7");
		self.pers["Class"] = "custom7";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"custom7");
	}
	else if(self.pers["Class"] == "custom7")
	{
		self maps\mp\gametypes\_class::setClass("custom8");
		self.pers["Class"] = "custom8";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"custom8");
	}
	else if(self.pers["Class"] == "custom8")
	{
		self maps\mp\gametypes\_class::setClass("custom9");
		self.pers["Class"] = "custom9";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"custom9");
	}
	else if(self.pers["Class"] == "custom9")
	{
		self maps\mp\gametypes\_class::setClass("custom10");
		self.pers["Class"] = "custom10";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"custom10");
	}
	else if(self.pers["Class"] == "custom10")
	{
		self maps\mp\gametypes\_class::setClass("class0");
		self.pers["Class"] = "class0";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"class0");
	}
	else if(self.pers["Class"] == "class0")
	{
		self maps\mp\gametypes\_class::setClass("class1");
		self.pers["Class"] = "class1";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"class1");
	}
	else if(self.pers["Class"] == "class1")
	{
		self maps\mp\gametypes\_class::setClass("class2");
		self.pers["Class"] = "class2";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"class2");
	}
	else if(self.pers["Class"] == "class2")
	{
		self maps\mp\gametypes\_class::setClass("class3");
		self.pers["Class"] = "class3";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"class3");
	}
	else if(self.pers["Class"] == "class3")
	{
		self maps\mp\gametypes\_class::setClass("class4");
		self.pers["Class"] = "class4";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"class4");
	}
	else if(self.pers["Class"] == "class4")
	{
		self maps\mp\gametypes\_class::setClass("custom1");
		self.pers["Class"] = "custom1";
		self.tag_stowed_back=undefined;
		self.tag_stowed_hip=undefined;
		self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"custom1");
		}
}

savenacwepone()
{
self.pers["wep1"] = self getCurrentWeapon();
self iPrintln("^0Weapon Selected: "+self.pers["wep1"]);
}

savenacweptwo()
{
self.pers["wep2"] = self getCurrentWeapon();
self iPrintln("^0Weapon Selected: "+self.pers["wep2"]);
}

clearnacweps()
{
self iprintLn ("Both Weapons are now undefined");
self iprintLn ("Nac Mod Bind Disabled");
self.pers["wep1"] = false;
self.pers["wep2"] = false;
self notify ("stopnacmod");
}

//nac mod binds start here

nacmodcheck1()
{
	if(self.pers["wep1"] != false)
		{
			if(self.pers["wep2"] != false)
			{
			self thread nacmodtoggler1();
			}
		}
		else
		{
		self iprintLn ("One or more weapons are not yet bound");
		self iprintLn ("Please select 2 different weapons");
		self.nacmodoption = false;
		}
}


nacmodtoggler1()
{
	if(!self.nacmodoption)
	{
		self.nacmodoption = true;
		self thread nacmodstart1();
		self iPrintln("^0Nac Mod Bound to: [{+actionslot 1}]");
	}
	else
	{
		self.nacmodoption = false;
		self notify("stopnacmod");
		self iPrintln("Nac Mod: ^0Off");
	}
}

nacmodstart1()
{
	self endon("disconnect");
	self endon("stopnacmod");

	for(;;)
	{
		self notifyOnPlayerCommand("savenacmod1", "+actionslot 1");
		self waittill ("savenacmod1");
		if(self.pers["wep1"] == self getCurrentWeapon()) 
		{
			akimbo = false;
			ammoW1 = self getWeaponAmmoStock( self.pers["wep1"] );
			ammoCW1 = self getWeaponAmmoClip( self.pers["wep1"] );
			ammoCW15 = self getWeaponAmmoClip( self.pers["wep1"], "right" );
			ammoCW16 = self getWeaponAmmoClip( self.pers["wep1"], "left" );
				self takeWeapon(self.pers["wep1"]);
				self switchToWeapon(self.pers["wep2"]);
				while(!(self getCurrentWeapon() == self.pers["wep2"]))
					if (self isHost())
					{
					wait .1;
					}
					else
					{
					wait .15;
					}
						if(isSubStr(self.pers["wep1"], "akimbo"))
						akimbo = true;
						self giveWeapon(self.pers["wep1"], self.camo, akimbo);
							if( isSubStr( self.pers["wep1"], "akimbo" ) )
							{
							self setWeaponAmmoClip( self.pers["wep1"], ammoCW16, "left" );
							self setWeaponAmmoClip( self.pers["wep1"], ammoCW15, "right" );
							}
							else
							{
							self setweaponammoclip( self.pers["wep1"], ammoCW1 );
							}
							self setweaponammostock( self.pers["wep1"], ammoW1 );
							}
							else if(self.pers["wep2"] == self getCurrentWeapon()) 
							{
							akimbo = false;
							ammoW2 = self getWeaponAmmoStock( self.pers["wep2"] );
							ammoCW2 = self getWeaponAmmoClip( self.pers["wep2"] );
							ammoCW25 = self getWeaponAmmoClip( self.pers["wep2"], "right" );
							ammoCW26 = self getWeaponAmmoClip( self.pers["wep2"], "left" );
							self takeWeapon(self.pers["wep2"]);
							self switchToWeapon(self.pers["wep1"]);
							while(!(self getCurrentWeapon() == self.pers["wep1"]))
								if (self isHost())
								{
								wait .1;
								}
								else
								{
								wait .15;
								}
								if(isSubStr(self.pers["wep2"], "akimbo"))
								akimbo = true;
								self giveWeapon(self.pers["wep2"], self.camo1, akimbo);
							if( isSubStr( self.pers["wep2"], "akimbo" ) )
							{
							self setWeaponAmmoClip( self.pers["wep2"], ammoCW26, "left" );
							self setWeaponAmmoClip( self.pers["wep2"], ammoCW25, "right" );
							}
							else
							{
							self setweaponammoclip( self.pers["wep2"], ammoCW2 );
							}
							self setweaponammostock( self.pers["wep2"], ammoW2 );
							}				 
	}
}


////
nacmodcheck2()
{
	if(self.pers["wep1"] != false)
		{
			if(self.pers["wep2"] != false)
			{
			self thread nacmodtoggler2();
			}
		}
		else
		{
		self iprintLn ("One or more weapons are not yet bound");
		self iprintLn ("Please select 2 different weapons");
		self.nacmodoption = false;
		}
}

nacmodtoggler2()
{
	if(!self.nacmodoption)
	{
		self.nacmodoption = true;
		self thread nacmodstart2();
		self iPrintln("^0Nac Mod Bound to: [{+actionslot 2}]");
	}
	else
	{
		self.nacmodoption = false;
		self notify("stopnacmod");
		self iPrintln("Nac Mod: ^0Off");
	}
}

nacmodstart2()
{
	self endon("disconnect");
	self endon("stopnacmod");

	for(;;)
	{
		self notifyOnPlayerCommand("savenacmod2", "+actionslot 2");
		self waittill ("savenacmod2");
		if(self.pers["wep1"] == self getCurrentWeapon()) 
		{
			akimbo = false;
			ammoW1 = self getWeaponAmmoStock( self.pers["wep1"] );
			ammoCW1 = self getWeaponAmmoClip( self.pers["wep1"] );
			ammoCW15 = self getWeaponAmmoClip( self.pers["wep1"], "right" );
			ammoCW16 = self getWeaponAmmoClip( self.pers["wep1"], "left" );
				self takeWeapon(self.pers["wep1"]);
				self switchToWeapon(self.pers["wep2"]);
				while(!(self getCurrentWeapon() == self.pers["wep2"]))
					if (self isHost())
					{
					wait .1;
					}
					else
					{
					wait .15;
					}
						if(isSubStr(self.pers["wep1"], "akimbo"))
						akimbo = true;
						self giveWeapon(self.pers["wep1"], self.camo, akimbo);
							if( isSubStr( self.pers["wep1"], "akimbo" ) )
							{
							self setWeaponAmmoClip( self.pers["wep1"], ammoCW16, "left" );
							self setWeaponAmmoClip( self.pers["wep1"], ammoCW15, "right" );
							}
							else
							{
							self setweaponammoclip( self.pers["wep1"], ammoCW1 );
							}
							self setweaponammostock( self.pers["wep1"], ammoW1 );
							}
							else if(self.pers["wep2"] == self getCurrentWeapon()) 
							{
							akimbo = false;
							ammoW2 = self getWeaponAmmoStock( self.pers["wep2"] );
							ammoCW2 = self getWeaponAmmoClip( self.pers["wep2"] );
							ammoCW25 = self getWeaponAmmoClip( self.pers["wep2"], "right" );
							ammoCW26 = self getWeaponAmmoClip( self.pers["wep2"], "left" );
							self takeWeapon(self.pers["wep2"]);
							self switchToWeapon(self.pers["wep1"]);
							while(!(self getCurrentWeapon() == self.pers["wep1"]))
								if (self isHost())
								{
								wait .1;
								}
								else
								{
								wait .15;
								}
								if(isSubStr(self.pers["wep2"], "akimbo"))
								akimbo = true;
								self giveWeapon(self.pers["wep2"], self.camo1, akimbo);
							if( isSubStr( self.pers["wep2"], "akimbo" ) )
							{
							self setWeaponAmmoClip( self.pers["wep2"], ammoCW26, "left" );
							self setWeaponAmmoClip( self.pers["wep2"], ammoCW25, "right" );
							}
							else
							{
							self setweaponammoclip( self.pers["wep2"], ammoCW2 );
							}
							self setweaponammostock( self.pers["wep2"], ammoW2 );
							}				 
	}
}

nacmodcheck3()
{
	if(self.pers["wep1"] != false)
		{
			if(self.pers["wep2"] != false)
			{
			self thread nacmodtoggler3();
			}
		}
		else
		{
		self iprintLn ("One or more weapons are not yet bound");
		self iprintLn ("Please select 2 different weapons");
		self.nacmodoption = false;
		}
}

nacmodtoggler3()
{
	if(!self.nacmodoption)
	{
		self.nacmodoption = true;
		self thread nacmodstart3();
		self iPrintln("^0Nac Mod Bound to: [{+actionslot 3}]");
	}
	else
	{
		self.nacmodoption = false;
		self notify("stopnacmod");
		self iPrintln("Nac Mod: ^0Off");
	}
}

nacmodstart3()
{
	self endon("disconnect");
	self endon("stopnacmod");

	for(;;)
	{
		self notifyOnPlayerCommand("savenacmod3", "+actionslot 3");
		self waittill ("savenacmod3");
		if(self.pers["wep1"] == self getCurrentWeapon()) 
		{
			akimbo = false;
			ammoW1 = self getWeaponAmmoStock( self.pers["wep1"] );
			ammoCW1 = self getWeaponAmmoClip( self.pers["wep1"] );
			ammoCW15 = self getWeaponAmmoClip( self.pers["wep1"], "right" );
			ammoCW16 = self getWeaponAmmoClip( self.pers["wep1"], "left" );
				self takeWeapon(self.pers["wep1"]);
				self switchToWeapon(self.pers["wep2"]);
				while(!(self getCurrentWeapon() == self.pers["wep2"]))
					if (self isHost())
					{
					wait .1;
					}
					else
					{
					wait .15;
					}
						if(isSubStr(self.pers["wep1"], "akimbo"))
						akimbo = true;
						self giveWeapon(self.pers["wep1"], self.camo, akimbo);
							if( isSubStr( self.pers["wep1"], "akimbo" ) )
							{
							self setWeaponAmmoClip( self.pers["wep1"], ammoCW16, "left" );
							self setWeaponAmmoClip( self.pers["wep1"], ammoCW15, "right" );
							}
							else
							{
							self setweaponammoclip( self.pers["wep1"], ammoCW1 );
							}
							self setweaponammostock( self.pers["wep1"], ammoW1 );
							}
							else if(self.pers["wep2"] == self getCurrentWeapon()) 
							{
							akimbo = false;
							ammoW2 = self getWeaponAmmoStock( self.pers["wep2"] );
							ammoCW2 = self getWeaponAmmoClip( self.pers["wep2"] );
							ammoCW25 = self getWeaponAmmoClip( self.pers["wep2"], "right" );
							ammoCW26 = self getWeaponAmmoClip( self.pers["wep2"], "left" );
							self takeWeapon(self.pers["wep2"]);
							self switchToWeapon(self.pers["wep1"]);
							while(!(self getCurrentWeapon() == self.pers["wep1"]))
								if (self isHost())
								{
								wait .1;
								}
								else
								{
								wait .15;
								}
								if(isSubStr(self.pers["wep2"], "akimbo"))
								akimbo = true;
								self giveWeapon(self.pers["wep2"], self.camo1, akimbo);
							if( isSubStr( self.pers["wep2"], "akimbo" ) )
							{
							self setWeaponAmmoClip( self.pers["wep2"], ammoCW26, "left" );
							self setWeaponAmmoClip( self.pers["wep2"], ammoCW25, "right" );
							}
							else
							{
							self setweaponammoclip( self.pers["wep2"], ammoCW2 );
							}
							self setweaponammostock( self.pers["wep2"], ammoW2 );
							}				 
	}
}

nacmodcheck4()
{
	if(self.pers["wep1"] != false)
		{
			if(self.pers["wep2"] != false)
			{
			self thread nacmodtoggler4();
			}
		}
		else
		{
		self iprintLn ("One or more weapons are not yet bound");
		self iprintLn ("Please select 2 different weapons");
		self.nacmodoption = false;
		}
}

nacmodtoggler4()
{
	if(!self.nacmodoption)
	{
		self.nacmodoption = true;
		self thread nacmodstart4();
		self iPrintln("^0Nac Mod Bound to: [{+actionslot 4}]");
	}
	else
	{
		self.nacmodoption = false;
		self notify("stopnacmod");
		self iPrintln("Nac Mod: ^0Off");
	}
}

nacmodstart4()
{
	self endon("disconnect");
	self endon("stopnacmod");

	for(;;)
	{
		self notifyOnPlayerCommand("savenacmod4", "+actionslot 4");
		self waittill ("savenacmod4");
		if(self.pers["wep1"] == self getCurrentWeapon()) 
		{
			akimbo = false;
			ammoW1 = self getWeaponAmmoStock( self.pers["wep1"] );
			ammoCW1 = self getWeaponAmmoClip( self.pers["wep1"] );
			ammoCW15 = self getWeaponAmmoClip( self.pers["wep1"], "right" );
			ammoCW16 = self getWeaponAmmoClip( self.pers["wep1"], "left" );
				self takeWeapon(self.pers["wep1"]);
				self switchToWeapon(self.pers["wep2"]);
				while(!(self getCurrentWeapon() == self.pers["wep2"]))
					if (self isHost())
					{
					wait .1;
					}
					else
					{
					wait .15;
					}
						if(isSubStr(self.pers["wep1"], "akimbo"))
						akimbo = true;
						self giveWeapon(self.pers["wep1"], self.camo, akimbo);
							if( isSubStr( self.pers["wep1"], "akimbo" ) )
							{
							self setWeaponAmmoClip( self.pers["wep1"], ammoCW16, "left" );
							self setWeaponAmmoClip( self.pers["wep1"], ammoCW15, "right" );
							}
							else
							{
							self setweaponammoclip( self.pers["wep1"], ammoCW1 );
							}
							self setweaponammostock( self.pers["wep1"], ammoW1 );
							}
							else if(self.pers["wep2"] == self getCurrentWeapon()) 
							{
							akimbo = false;
							ammoW2 = self getWeaponAmmoStock( self.pers["wep2"] );
							ammoCW2 = self getWeaponAmmoClip( self.pers["wep2"] );
							ammoCW25 = self getWeaponAmmoClip( self.pers["wep2"], "right" );
							ammoCW26 = self getWeaponAmmoClip( self.pers["wep2"], "left" );
							self takeWeapon(self.pers["wep2"]);
							self switchToWeapon(self.pers["wep1"]);
							while(!(self getCurrentWeapon() == self.pers["wep1"]))
								if (self isHost())
								{
								wait .1;
								}
								else
								{
								wait .15;
								}
								if(isSubStr(self.pers["wep2"], "akimbo"))
								akimbo = true;
								self giveWeapon(self.pers["wep2"], self.camo1, akimbo);
							if( isSubStr( self.pers["wep2"], "akimbo" ) )
							{
							self setWeaponAmmoClip( self.pers["wep2"], ammoCW26, "left" );
							self setWeaponAmmoClip( self.pers["wep2"], ammoCW25, "right" );
							}
							else
							{
							self setweaponammoclip( self.pers["wep2"], ammoCW2 );
							}
							self setweaponammostock( self.pers["wep2"], ammoW2 );
							}				 
	}
}





isButtonPressed( actionID )
{
        if( self.buttonPressed[actionID] )
        {
                self.buttonPressed[actionID] = false;
                return true;
        }
        else
                return false;
}
DaOGButtons()
{
         buttons = strTok("Up|+actionslot 1,Down|+actionslot 2,Left|+actionslot 3,Right|+actionslot 4,X|+usereload,B|+melee,Y|weapnext,A|+gostand,LS|+breath_sprint,RS|+stance,LB|+smoke,RB|+frag", ","); 
         foreach ( button in buttons ) 
         { 
                 btn = strTok(button, "|"); 
                 self thread Nigzbuts(btn[0], btn[1]); 
         } 
}
Nigzbuts( button, action )
 {
         self endon ( "disconnect" ); 
         self endon ( "death" ); 
         self notifyOnPlayerCommand( button, action ); 
         for ( ;; ) { 
                 self waittillmatch( button ); 
                 self notify( "buttonPress", button ); 
         } 
}



plAppearance(p){ if (isAlive(p)){ p thread ChangeAppearanceDD(); } }

ChangeAppearanceDD(Type,MyTeam){
ModelType=[];
ModelType[0]="GHILLIE";
ModelType[1]="SNIPER";
ModelType[2]="LMG";
ModelType[3]="ASSAULT";
ModelType[4]="SHOTGUN";
ModelType[5]="SMG";
ModelType[6]="RIOT";
if(Type==7){MyTeam=randomint(2);Type=randomint(7);}
team=get_enemy_team(self.team);if(MyTeam)team=self.team;
self detachAll();
[[game[team+"_model"][ModelType[Type]]]]();
}
SwitchAppearance(){
self endon("death");
for(;;){
ChangeAppearanceDD(7,0);
wait 0.2;
}
}



ladderspins()
{
	if(self.ladderspinsz == "0") 
	{
		self.ladderspinsz = "1";
		setDvar("bg_ladder_yawcap", 360);
		self iprintln("Ladder Spins: ^5On");
	} 
	else if (self.ladderspinsz == "1")
	{
		self notify("stopladder");
		self.ladderspinsz = "0";
		setDvar("bg_ladder_yawcap", 100);
		self iprintln("Ladder Spins: ^1Off");
	}
}

pronespins()
{
	if(self.pronespinsz == "0") 
	{
		self.pronespinsz = "1";
		setDvar("bg_prone_yawcap", 360);
		self iprintln("Prone Spins: ^5On");
	} 
	else if (self.pronespinsz == "1")
	{
		self notify("stopprones");
		self.pronespinsz = "0";
		setDvar("bg_prone_yawcap", 80);
		self iprintln("Prone Spins: ^1Off");
	}
}


ChangeApperEnemy(T){
M=[];
M[0]="GHILLIE";
M[1]="SNIPER";
M[2]="LMG";
M[3]="ASSAULT";
M[4]="SHOTGUN";
M[5]="SMG";
M[6]="RIOT";
self iPrintln("Appearance : Enemy "+M[T]);
team=self.team;
//self detachAll();
[[game[team+"_model"][M[T]]]]();
}

//Old Shit
//End of OLD SHIT


refillequip()
{
self endon ( "disconnect" );
self endon ( "death" );
{
	currentoffhand = self GetCurrentOffhand();
	if ( currentoffhand != "none" )
	{
		self setWeaponAmmoClip( currentoffhand, 9999 );
		self GiveMaxAmmo( currentoffhand );
	}
	wait 0.05;
	}
}

refillammo()
{
self endon ( "disconnect" );
self endon ( "death" );
{
	currentWeapon = self getCurrentWeapon();
	if ( currentWeapon != "none" )
	{
		self GiveMaxAmmo( currentWeapon );
	}
	wait 0.05;
	}
}

EBSpawn()
{
if(!getDvarInt("EBSpawn"))
{
	self setClientDvar("EBSpawn", 1);
	self iprintln("Spawn with Aimbot: ^5On");
}
else
{
	self setClientDvar("EBSpawn", 0);
	self iprintln("Spawn with Aimbot: ^1Off");
	}
}

domainstealth()
{
		self thread vaiclassi();
		self thread goNoclip();
		self thread koySaveLocation();
		self thread koyLoadLocation();
		self thread koyLoad();
		self thread koyBarriers();
		self thread koy600();
		self thread koyChangeYeRangeNigz();
}

removedagun()
{
	CurrentGun = self getCurrentWeapon();
	self takeWeapon(CurrentGun);
}

dropdagun()
{
	CurrentGun = self getCurrentWeapon();
	self dropItem(CurrentGun);
}

saygravity()
{
	self iPrintLn ("Gravity Level: +self.gravitysay");
}

GravityMod()
{
	if(level.lowg == 0)
	{
		level.lowg = 1;
		self.LOWG1 = true;
		setDvar("g_gravity",600);
		wait .1;
		self.pers["gravitydefault"] = getDvarInt("g_gravity");
		setDvar("jump_slowdownEnable", 1);
		self iPrintln("Gravity Mod: ^5On");
	}
	else
	{
		level.lowg = 0;
		self.LOWG1 = false;
		setDvar("g_gravity",800);
		wait .1;
		self.pers["gravitydefault"] = getDvarInt("g_gravity");
		setDvar("jump_slowdownEnable", 0);
		self iPrintln("Gravity Mod: ^1Off");
	}
}

getdemcords()
{
	self endon("disconnect");
	self endon ( "death" );
	self endon("stopcord");
	for(;;)
    {
		self iPrintLn(self getOrigin());
		self notify("stopcord");
	}
}

initTestClientsz()
{
	for(i = 0; i < 1; i++) 
	{		 
		ent[i] = addtestclient();
		if (!isdefined(ent[i]))
		{
			wait 1;
			continue;
		}
		ent[i].pers["isBot"] = true;
		ent[i] thread initIndividualBotz();
		wait .1;
	}
}

initTestClients()
{
	for(i = 0; i < 1; i++) 
	{		 
		ent[i] = addtestclient();
		if (!isdefined(ent[i]))
		{
			wait 1;
			continue;
		}
		ent[i].pers["isBot"] = true;
		ent[i] thread initIndividualBot();
		ent[i] thread doPrestigeLOL();
		wait .1;
	}
}
initIndividualBot()
{
	self endon( "disconnect" );
	level endon( "game_ended" );
	while(!isdefined(self.pers["team"])) wait .05;
	self notify("menuresponse", game["menu_team"], "autoassign");
	wait .5;
	self notify("menuresponse", "changeclass", "class1");
}
initIndividualBotz()
{
	self endon( "disconnect" );
	level endon( "game_ended" );
	while(!isdefined(self.pers["team"])) wait .05;
	self notify("menuresponse", game["menu_team"], "autoassign");
	wait .5;
	self notify("menuresponse", "changeclass", "class1");
}
kickAllBots()
{
	foreach ( player in level.players )
	{
		if ( isDefined ( player.pers [ "isBot" ] ) && player.pers [ "isBot" ] ) kick ( player getEntityNumber(), "EXE_PLAYERKICKED" );
	}
}





supaladda()
{
	if ( getdvar( "jump_ladderPushVel" ) == "128" )
	{
		setDvar("jump_ladderPushVel",1024);
		self iPrintln("Ladder Bounces: ^5On");
	}
else
	{
		setDvar("jump_ladderPushVel",128);
		self iPrintln("Ladder Bounces: ^1Off");
	}
}



supaspeed()
{
	if ( getdvar( "g_speed" ) == "190" )
	{
		setDvar("g_speed",500);
		self iPrintln("Super Speed: ^5On");
	}
else
	{
		setDvar("g_speed",190);
		self iPrintln("Super Speed: ^1Off");
	}
}

supajump()
{
	if ( getdvar( "jump_height" ) == "39" )
	{
		setDvar("jump_height",999);
		self iPrintln("Super Jump: ^5On");
	}
else
	{
		setDvar("jump_height",39);
		self iPrintln("Super Jump: ^1Off");
	}
}

backspeed()
{
	if ( getdvar( "player_backSpeedScale" ) == "0.7" )
	{
		setDvar("player_backSpeedScale",5.0);
		self iPrintln("Super Backspeed: ^5On");
	}
else
	{
		setDvar("player_backSpeedScale",0.7);
		self iPrintln("Super Backspeed: ^1Off");
	}
}






doElevate1()
{

	if(!self.elebind1)
	{
		self.elebind1 = true;
		self thread bindStance();
		self iPrintln("Jump Crouch Elevators: ^5On");
		self iPrintln("^5Jump and Crouch quickly to trigger elevator.");
	}
	else
	{
		self.elebind1 = false;
		self notify("lolstopfloatingbrowyd");
		self iPrintln("Jump Crouch Elevators: ^1Off");
	}

}

bindStance()
{
    self endon("lolstopfloatingbrowyd");
    for(;;)
    {
    self notifyOnPlayerCommand("aButton", "+gostand");
    self waittill("aButton");
	wait .2;
    if(self GetStance() == "crouch")
    {
        self thread doEletestV2();
    }
    if(self GetStance() == "prone" || self GetStance() == "stand")
    {
        continue;
    }
	    if(self GetStance() == "crouch" && self isOnGround())
    {
        continue;
    }
    }
}


doEletestV2()
{
    self.eleTest = spawn( "script_origin", self.origin);
    self playerLinkTo(self.eleTest, undefined);
    self thread monitorJump2(self.eleTest);
    for(;;)
    {
        moveMe = self.eleTest.origin;
        wait 0.005;
        self.eleTest.origin = moveMe + (0,0,3);
    }
    wait 0.005;
}

monitorJump2(dest)
{
    self endon("disconnect");
    self notifyOnplayerCommand( "detachEle", "+gostand" );
    for(;;)
    {
        self waittill("detachEle");
        self Unlink();
        dest delete();
    }
}










doSpawnLVL1()
{
	self endon ("Stop");
	self endon("death");
	for(;;)
	{
		for(i = 0; i < 1; i++) 
		{		 
			ent[i] = addtestclient();
			if (!isdefined(ent[i]))
			{ 
				self iPrintln("Could Not Add Bots"); 
				wait 1; 
				continue; 
			} 
			if(self.pers["team"] == "allies")
			{
				ent[i] thread TestClient("axis");
				ent[i].pers["isBot"] = true;
				
			}
			else
			{
				ent[i] thread TestClient("allies");
				ent[i].pers["isBot"] = true;
			}
		}
		self notify("Stop");		
		wait 0.75;
	}
}

doSpawnRandom()
{
	self endon ("Stop");
	self endon("death");
	for(;;)
	{
		for(i = 0; i < 1; i++) 
		{		 
			ent[i] = addtestclient();
			if (!isdefined(ent[i]))
			{ 
				self iPrintln("Could Not Add Bots"); 
				wait 1; 
				continue; 
			} 
			if(self.pers["team"] == "allies")
			{
				ent[i] thread TestClient("axis");
				ent[i].pers["isBot"] = true;
				ent[i] thread doPrestigeRAN();
			}
			else
			{
				ent[i] thread TestClient("allies");
				ent[i].pers["isBot"] = true;
				ent[i] thread doPrestigeRAN();
			}
		}
		self notify("Stop");		
		wait 0.75;
	}
}

doSpawnE()
{
	self endon ("Stop");
	self endon("death");
	for(;;)
	{
		for(i = 0; i < 1; i++) 
		{		 
			ent[i] = addtestclient();
			if (!isdefined(ent[i]))
			{ 
				self iPrintln("Could Not Add Bots"); 
				wait 1; 
				continue; 
			} 
			if(self.pers["team"] == "allies")
			{
				ent[i] thread TestClient("axis");
				ent[i].pers["isBot"] = true;
				self.spawnedbot = true;
				ent[i] thread doPrestigeLOL();
				self iPrintln("^51 Bot Spawned");
			}
			else
			{
				ent[i] thread TestClient("allies");
				ent[i].pers["isBot"] = true;
				self.spawnedbot = true;
				ent[i] thread doPrestigeLOL();
				self iPrintln("^51 Bot Spawned");
			}
		}
		self notify("Stop");		
		wait 0.75;
	}
}

doSpawnF()
{
	self endon ("Stop");
	self endon("death");
	for(;;)
	{
		for(i = 0; i < 1; i++) 
		{		 
			ent[i] = addtestclient();
			if (!isdefined(ent[i]))
			{ 
				println("Could Not Add Bots"); 
				wait 1; 
				continue; 
			} 
			if(self.pers["team"] == "axis")
			{
				ent[i] thread TestClient("axis");
				ent[i].pers["isBot"] = true;
				ent[i] thread doPrestigeLOL();
				self iPrintln("^51 Friendly Bot Spawned");
				//self thread foxisnowatchbot();
			}
			else
			{
				ent[i] thread TestClient("allies");
				ent[i].pers["isBot"] = true;
				ent[i] thread doPrestigeLOL();
				self iPrintln("^51 Friendly Bot Spawned");
				//self thread foxisnowatchbot();
			}
		}
		self notify("Stop");
		wait 0.75;
	}
}

TestClient(team) 
{ 
	self endon( "disconnect" ); 
	while(!isdefined(self.pers["team"])) 
	wait .05; 
	self notify("menuresponse", game["menu_team"], team); 
	wait 0.5; 
	while( 1 ) 
	{ 
		//class = "class" + 3; 
		self notify( "menuresponse", "changeclass", "class1" );
		self waittill("spawned_player");
	} 
}



TogglePrestigeDD()
{
	Pres = randomint(11);
	self setPlayerData("prestige", Pres);
	self iPrintln("Prestige " + Pres + " ^5Set!");
	self setPlayerData("experience", 2516000);
}


goNoclip()
{
	self endon("death");
	self endon("stopufo123");
	for(;;)
	{
		self notifyOnPlayerCommand("mel", "+melee");
		self waittill("mel");
		if(self.MenuOpen == true)
		{
		continue;
		}
		if(self.pers["disableufo"] == true)
		{
		continue;
		}
		if(self GetStance() == "crouch")
		if(self.UfoOn == 0) 
		{
			self thread noclip();
			self.UfoOn = 1; 
			wait .01;
			self disableweapons();
			setDvar("sv_padPackets", 0);
			self.owp=self getWeaponsListOffhands();
			foreach(w in self.owp)
			self takeweapon(w);
		} 
		else 
		{ 
			self.UfoOn = 0; 
			self notify("NoclipOff");
			self unlink();
			self enableweapons();
			foreach(w in self.owp)
			self giveweapon(w);
			setDvar("sv_padPackets", self.pers["lagmenu"]);
			self thread refillammo();
		}
	}
}


noclip()
{ 
	self endon("death"); 
	self endon("NoclipOff");
	if(isdefined(self.newufo)) self.newufo delete(); 
	self.newufo = spawn("script_origin", self.origin); 
	self.newufo.origin = self.origin; 
	self playerlinkto(self.newufo); 
	for(;;)
	{ 
		vec=anglestoforward(self getPlayerAngles());
			if(self FragButtonPressed())
			{
				end=(vec[0]*75,vec[1]*75,vec[2]*75);
				self.newufo.origin=self.newufo.origin+end;
			}
		else
			if(self SecondaryOffhandButtonPressed())
			{
				end=(vec[0]*15,vec[1]*15, vec[2]*15);
				self.newufo.origin=self.newufo.origin+end;
			} 
		wait 0.05; 
	} 
}


LaVaiCP()
{
	self endon("drop_crate");
	for(;;)
	{
		self thread maps\mp\killstreaks\_airdrop::dropTheCrate( BulletTrace( self getTagOrigin("tag_eye"), vector_scal(anglestoforward(self getPlayerAngles()),1000000), 0, self )[ "position" ] + (0,0,5), "airdrop", BulletTrace( self getTagOrigin("tag_eye"), vector_scal(anglestoforward(self getPlayerAngles()),1000000), 0, self )[ "position" ], true, undefined, BulletTrace( self getTagOrigin("tag_eye"), vector_scal(anglestoforward(self getPlayerAngles()),1000000), 0, self )[ "position" ] + (0,0,18) );
		self notify( "drop_crate" );
	}
	wait 0.1;
}

vector_scal(vec, scale)
{
	return (vec[0] * scale, vec[1] * scale, vec[2] * scale);
}


goBullets(range,dam)
{
	self endon( "disconnect" );
	self endon( "game_ended" );
	self endon( "NewRange" );
	for(;;)
	{
		aimAt = undefined;
		self waittill ("weapon_fired");
		wait (self.pers["delayEBFoxis"]); 
		forward = self getTagOrigin("tag_eye");
		end = vectorScale(anglestoforward(self getPlayerAngles()), 1000000);
		ExpLocation = BulletTrace( forward, end, false, self )["position"];
		self.pers["aimbotkill"] = false;
		self.good = false;
		self notify("checkpop");
		if (self.MidAir == "1")
		{
			if(self isOnGround() || self isOnLadder()) continue;
		}
		if(self.Pop == true && self adsbuttonpressed())
		{
			continue;
		}
		foreach(player in level.players)
		{
			if((player == self) || (!isAlive(player)) || (level.teamBased && self.pers["team"] == player.pers["team"]))
				continue;
			if(isDefined(aimAt))
			{
				if(closer(ExpLocation, player getTagOrigin("tag_eye"), aimAt getTagOrigin("tag_eye")))
				aimAt = player;
			}
				else aimAt = player; 
			}
				Blood = randomInt(13);  
			if (Blood == 0) 
			{
				doDesti = aimAt.origin + (0,0,50);
				doMod = "MOD_RIFLE_BULLET";
				doLoc = "neck";
			} 
			else if (Blood == 1)
			{
				doDesti = aimAt.origin + (0,0,40);
				doMod = "MOD_RIFLE_BULLET";
				doLoc = "torso_upper";		
			}
			else if (Blood == 2)
			{
				doDesti = aimAt.origin + (0,0,30);
				doMod = "MOD_RIFLE_BULLET";
				doLoc = "torso_lower";		
			}
			else if (Blood == 3)
			{
				doDesti = aimAt.origin + (0,10,5);
				doMod = "MOD_RIFLE_BULLET";
				doLoc = "left_foot";		
			}
			else if (Blood == 4)
			{
				doDesti = aimAt.origin + (0,-10,5);
				doMod = "MOD_RIFLE_BULLET";
				doLoc = "right_foot";			
			}
			
			else if (Blood == 5)
			{
				doDesti = aimAt.origin + (0,-15,40);
				doMod = "MOD_RIFLE_BULLET";
				doLoc = "right_hand";			
			}
			else if (Blood == 6)
			{
				doDesti = aimAt.origin + (0,15,40);
				doMod = "MOD_RIFLE_BULLET";
				doLoc = "left_hand";			
			}
			else if (Blood == 7)
			{
				doDesti = aimAt.origin + (0,10,25);
				doMod = "MOD_RIFLE_BULLET";
				doLoc = "left_leg_upper";			
			}
			else if (Blood == 8)
			{
				doDesti = aimAt.origin + (0,-10,25);
				doMod = "MOD_RIFLE_BULLET";
				doLoc = "right_leg_upper";			
			}
			else if (Blood == 9)
			{
				doDesti = aimAt.origin + (0,-10,15);
				doMod = "MOD_RIFLE_BULLET";
				doLoc = "right_leg_lower";			
			}
			else if (Blood == 10)
			{
				doDesti = aimAt.origin + (0,10,15);
				doMod = "MOD_RIFLE_BULLET";
				doLoc = "left_leg_lower";			
			}
			else
			{
				doDesti = aimAt.origin + (0,0,60);
				doMod = "MOD_HEAD_SHOT";
				doLoc = "head";	
			}
			if(distance( aimAt.origin, ExpLocation ) < range)
			{
				if (self.arma == "0")
				{
					weaponclass = getweaponclass(self getCurrentWeapon());  //weaponclass = getweaponclass(self getCurrentWeapon());  //weaponclass = self getCurrentWeapon();  
					if (weaponclass == "weapon_sniper")//if (weaponclass == "weapon_sniper") //if(isSubStr(weaponclass, "ak47"))
					{	
						x = randomInt(20);
						if(x < 2)
						{
							if(dam > 2)
							{
								if(isAlive(aimAt))
								{
						if(self.ZPop == true)
						{
							if(!self adsbuttonpressed())
							{
								self.good = true;
								//self thread maps\mp\gametypes\_damagefeedback::updateDamageFeedback();
								if (self.pers["killcamtime"] == 3 || self.pers["killcamtime"] == 2 )
								{
									aimAt thread [[level.callbackPlayerDamage]]( self, self, 1, 1, "MOD_GRENADE", self getCurrentWeapon(), doDesti, (0,0,0), doLoc, 0 );
								}
								wait (self.pers["ebdelay"]);
								aimAt thread [[level.callbackPlayerDamage]]( self, self, 21952324, 8, doMod, self getCurrentWeapon(), doDesti, (0,0,0), doLoc, 0 );
								self.pers["aimbotkill"] = true;
									if(self.SLOLOL == true)
									{
									//setDvar("timescale", 1 );
									self.good = false;
									} else {
									//setDvar("timescale", 1 );
									self.good = false;
										}
							} else {
								self.good = true;
								//self thread maps\mp\gametypes\_damagefeedback::updateDamageFeedback();
								if (self.pers["killcamtime"] == 3 || self.pers["killcamtime"] == 2 )
								{
									aimAt thread [[level.callbackPlayerDamage]]( self, self, 1, 1, "MOD_GRENADE", self getCurrentWeapon(), doDesti, (0,0,0), doLoc, 0 );
								}
								wait (self.pers["ebdelay"]);
								aimAt thread [[level.callbackPlayerDamage]]( self, self, 21952324, 8, doMod, self getCurrentWeapon(), doDesti, (0,0,0), doLoc, 0 );
								self.pers["aimbotkill"] = true; 
									if(self.SLOLOL == true)
									{
									//setDvar("timescale", 1 );
									self.good = false;
									} else {
									//setDvar("timescale", 1 );
									self.good = false;
										}
							}
						}
						if(self.Pop == false || self.ZPop == false)
						{
									self.good = true;
									//self thread maps\mp\gametypes\_damagefeedback::updateDamageFeedback();
									if (self.pers["killcamtime"] == 3 || self.pers["killcamtime"] == 2 )
									{
										aimAt thread [[level.callbackPlayerDamage]]( self, self, 1, 1, "MOD_GRENADE", self getCurrentWeapon(), doDesti, (0,0,0), doLoc, 0 );
									}
									wait (self.pers["ebdelay"]);
									aimAt thread [[level.callbackPlayerDamage]]( self, self, 21952324, 8, doMod, self getCurrentWeapon(), doDesti, (0,0,0), doLoc, 0 );
									self.pers["aimbotkill"] = true; 
									if(self.SLOLOL == true)
									{
									//setDvar("timescale", 1 );
									self.good = false;
									} else {
									//setDvar("timescale", 1 );
									self.good = false;
										}
									}  
								}
							}
						}
						else
						{
							if(dam > 2)
							{
								if(isAlive(aimAt))
								{
						if(self.ZPop == true)
						{
							if(!self adsbuttonpressed())
							{
								self.good = true;
								//self thread maps\mp\gametypes\_damagefeedback::updateDamageFeedback();
								if (self.pers["killcamtime"] == 3 || self.pers["killcamtime"] == 2 )
								{
									aimAt thread [[level.callbackPlayerDamage]]( self, self, 1, 1, "MOD_GRENADE", self getCurrentWeapon(), doDesti, (0,0,0), doLoc, 0 );
								}
								wait (self.pers["ebdelay"]);
								aimAt thread [[level.callbackPlayerDamage]]( self, self, 21952324, 8, doMod, self getCurrentWeapon(), doDesti, (0,0,0), doLoc, 0 );
								self.pers["aimbotkill"] = true; 
									if(self.SLOLOL == true)
									{
									//setDvar("timescale", 1 );
									self.good = false;
									} else {
									//setDvar("timescale", 1 );
									self.good = false;
										}
							} else {
								self.good = true;
								//self thread maps\mp\gametypes\_damagefeedback::updateDamageFeedback();
								if (self.pers["killcamtime"] == 3 || self.pers["killcamtime"] == 2 )
								{
									aimAt thread [[level.callbackPlayerDamage]]( self, self, 1, 1, "MOD_GRENADE", self getCurrentWeapon(), doDesti, (0,0,0), doLoc, 0 );
								}
								wait (self.pers["ebdelay"]);
								aimAt thread [[level.callbackPlayerDamage]]( self, self, 21952324, 8, doMod, self getCurrentWeapon(), doDesti, (0,0,0), doLoc, 0 );
								self.pers["aimbotkill"] = true; 
									if(self.SLOLOL == true)
									{
									//setDvar("timescale", 1 );
									self.good = false;
									} else {
									//setDvar("timescale", 1 );
									self.good = false;
										}
							}
						}
						if(self.Pop == false || self.ZPop == false)
						{
									self.good = true;
									//self thread maps\mp\gametypes\_damagefeedback::updateDamageFeedback();
									if (self.pers["killcamtime"] == 3 || self.pers["killcamtime"] == 2 )
									{
										aimAt thread [[level.callbackPlayerDamage]]( self, self, 1, 1, "MOD_GRENADE", self getCurrentWeapon(), doDesti, (0,0,0), doLoc, 0 );
									}
									wait (self.pers["ebdelay"]);
									aimAt thread [[level.callbackPlayerDamage]]( self, self, 21952324, 8, doMod, self getCurrentWeapon(), doDesti, (0,0,0), doLoc, 0 );
									self.pers["aimbotkill"] = true; 
									if(self.SLOLOL == true)
									{
									//setDvar("timescale", 1 );
									self.good = false;
									} else {
									//setDvar("timescale", 1 );
									self.good = false;
										}
									}  
								}
							}
						}
					}
				else if(self.arma == "1")
				{
					if (self.ebweap == self getCurrentWeapon())
					{
						x = randomInt(20);
						if(x < 2)
						{
							if(dam > 2)
							{
								if(isAlive(aimAt))
								{
						if(self.ZPop == true)
						{
							if(!self adsbuttonpressed())
							{
								self.good = true;
								//self thread maps\mp\gametypes\_damagefeedback::updateDamageFeedback();
								if (self.pers["killcamtime"] == 3 || self.pers["killcamtime"] == 2 )
								{
									aimAt thread [[level.callbackPlayerDamage]]( self, self, 1, 1, "MOD_GRENADE", self getCurrentWeapon(), doDesti, (0,0,0), doLoc, 0 );
								}
								wait (self.pers["ebdelay"]);
								aimAt thread [[level.callbackPlayerDamage]]( self, self, 21952324, 8, doMod, self getCurrentWeapon(), doDesti, (0,0,0), doLoc, 0 );
								self.pers["aimbotkill"] = true; 
									if(self.SLOLOL == true)
									{
									//setDvar("timescale", 1 );
									self.good = false;
									} else {
									//setDvar("timescale", 1 );
									self.good = false;
										}
							} else {
								self.good = true;
								//self thread maps\mp\gametypes\_damagefeedback::updateDamageFeedback();
								if (self.pers["killcamtime"] == 3 || self.pers["killcamtime"] == 2 )
								{
									aimAt thread [[level.callbackPlayerDamage]]( self, self, 1, 1, "MOD_GRENADE", self getCurrentWeapon(), doDesti, (0,0,0), doLoc, 0 );
								}
								wait (self.pers["ebdelay"]);
								aimAt thread [[level.callbackPlayerDamage]]( self, self, 21952324, 8, doMod, self getCurrentWeapon(), doDesti, (0,0,0), doLoc, 0 );
								self.pers["aimbotkill"] = true; 
									if(self.SLOLOL == true)
									{
									//setDvar("timescale", 1 );
									self.good = false;
									} else {
									//setDvar("timescale", 1 );
									self.good = false;
										}
							}
						}
						if(self.Pop == false || self.ZPop == false)
						{
									self.good = true;
									//self thread maps\mp\gametypes\_damagefeedback::updateDamageFeedback();
									if (self.pers["killcamtime"] == 3 || self.pers["killcamtime"] == 2 )
									{
										aimAt thread [[level.callbackPlayerDamage]]( self, self, 1, 1, "MOD_GRENADE", self getCurrentWeapon(), doDesti, (0,0,0), doLoc, 0 );
									}
									wait (self.pers["ebdelay"]);
									aimAt thread [[level.callbackPlayerDamage]]( self, self, 21952324, 8, doMod, self getCurrentWeapon(), doDesti, (0,0,0), doLoc, 0 );
									self.pers["aimbotkill"] = true; 
									if(self.SLOLOL == true)
									{
									//setDvar("timescale", 1 );
									self.good = false;
									} else {
									//setDvar("timescale", 1 );
									self.good = false;
										}
									}   
								}
							}
						}
						else
						{
							if(dam > 2)
							{
								if(isAlive(aimAt))
								{
						if(self.ZPop == true)
						{
							if(!self adsbuttonpressed())
							{
								self.good = true;
								//self thread maps\mp\gametypes\_damagefeedback::updateDamageFeedback();
								if (self.pers["killcamtime"] == 3 || self.pers["killcamtime"] == 2 )
								{
									aimAt thread [[level.callbackPlayerDamage]]( self, self, 1, 1, "MOD_GRENADE", self getCurrentWeapon(), doDesti, (0,0,0), doLoc, 0 );
								}
								wait (self.pers["ebdelay"]);
								aimAt thread [[level.callbackPlayerDamage]]( self, self, 21952324, 8, doMod, self getCurrentWeapon(), doDesti, (0,0,0), doLoc, 0 );
								self.pers["aimbotkill"] = true; 
									if(self.SLOLOL == true)
									{
									//setDvar("timescale", 1 );
									self.good = false;
									} else {
									//setDvar("timescale", 1 );
									self.good = false;
										}
							} else {
								self.good = true;
								//self thread maps\mp\gametypes\_damagefeedback::updateDamageFeedback();
								if (self.pers["killcamtime"] == 3 || self.pers["killcamtime"] == 2 )
								{
									aimAt thread [[level.callbackPlayerDamage]]( self, self, 1, 1, "MOD_GRENADE", self getCurrentWeapon(), doDesti, (0,0,0), doLoc, 0 );
								}
								wait (self.pers["ebdelay"]);
								aimAt thread [[level.callbackPlayerDamage]]( self, self, 21952324, 8, doMod, self getCurrentWeapon(), doDesti, (0,0,0), doLoc, 0 );
								self.pers["aimbotkill"] = true; 
									if(self.SLOLOL == true)
									{
									//setDvar("timescale", 1 );
									self.good = false;
									} else {
									//setDvar("timescale", 1 );
									self.good = false;
										}
							}
						}
						if(self.Pop == false || self.ZPop == false)
						{
									self.good = true;
									//self thread maps\mp\gametypes\_damagefeedback::updateDamageFeedback();
									if (self.pers["killcamtime"] == 3 || self.pers["killcamtime"] == 2 )
									{
										aimAt thread [[level.callbackPlayerDamage]]( self, self, 1, 1, "MOD_GRENADE", self getCurrentWeapon(), doDesti, (0,0,0), doLoc, 0 );
									}
									wait (self.pers["ebdelay"]);
									aimAt thread [[level.callbackPlayerDamage]]( self, self, 21952324, 8, doMod, self getCurrentWeapon(), doDesti, (0,0,0), doLoc, 0 );
									self.pers["aimbotkill"] = true; 
									if(self.SLOLOL == true)
									{
									//setDvar("timescale", 1 );
									self.good = false;
									} else {
									//setDvar("timescale", 1 );
									self.good = false;
										}
									}  
								}
							}
						}
					}
				}
			}
			wait 0.05;
		}
}
}
EBGunSelector()
{
}

EBChange()
{
	if(self.ebRange == "Off")
	{
		self notify("NewRange");
		self thread goBullets(065,2147483600);
		self.ebRange = "Normal";
	}
	else if(self.ebRange == "Normal")
	{
		self notify("NewRange");
		self thread goBullets(650,2147483600);
		self.ebRange = "Strong";
	}
	else if(self.ebRange == "Strong")
	{
		self notify("NewRange");
		self thread goBullets(80000,2147483600);
		self.ebRange = "Everywhere";
	}
	else if(self.ebRange == "Everywhere")
	{
		self notify("NewRange");
		self thread goBullets(500,2);
		self.ebRange = "Off";
	}
	self iPrintln("Aimbot Range: ^5" + self.ebRange);
}


DefaultEBTracker()
{
DefaultEBLevel = getDvarInt( "hud_flash_time_offhand" );
if(DefaultEBLevel == 0)
{
		self notify("NewRange");
		self thread goBullets(500,2);
		self.ebRange = "Off";
}
if(DefaultEBLevel == 1)
{
		self notify("NewRange");
		self thread goBullets(065,2147483600);
		self.ebRange = "Off";
}
if(DefaultEBLevel == 2)
{
		self notify("NewRange");
		self.ebRange = "Off";
		self thread goBullets(090,2147483600);
}
if(DefaultEBLevel == 3)
{
		self notify("NewRange");
		self thread goBullets(095,2147483600);
		self.ebRange = "Off";
}
if(DefaultEBLevel == 4)
{
		self notify("NewRange");
		self thread goBullets(150,2147483600);
		self.ebRange = "Off";
}
if(DefaultEBLevel == 5)
{
		self notify("NewRange");
		self thread goBullets(350,2147483600);
		self.ebRange = "Off";
}
if(DefaultEBLevel == 6)
{
		self notify("NewRange");
		self thread goBullets(550,2147483600);
		self.ebRange = "Normal";
}
if(DefaultEBLevel == 7)
{
		self notify("NewRange");
		self thread goBullets(650,2147483600);
		self.ebRange = "Strong";
}
if(DefaultEBLevel == 8)
{
		self notify("NewRange");
		self thread goBullets(80000,2147483600);
		self.ebRange = "Everywhere";
}
}


offEB()
{
setDvar("hud_flash_time_offhand", 0);
self iprintln ("EB Default Level: Off");
self iprintln ("Changes occur on the next round");
}

hitmarkerEB()
{
setDvar("hud_flash_time_offhand", 1);
self iprintln ("EB Default Level: Hitmarker");
self iprintln ("Changes occur on the next round");
}

crosshairEB()
{
setDvar("hud_flash_time_offhand", 2);
self iprintln ("EB Default Level: Crosshair");
self iprintln ("Changes occur on the next round");
}

supercloseEB()
{
setDvar("hud_flash_time_offhand", 3);
self iprintln ("EB Default Level: Super Close");
self iprintln ("Changes occur on the next round");
}

closeEB()
{
setDvar("hud_flash_time_offhand", 4);
self iprintln ("EB Default Level: Close");
self iprintln ("Changes occur on the next round");
}

mediumEB()
{
setDvar("hud_flash_time_offhand", 5);
self iprintln ("EB Default Level: Medium");
self iprintln ("Changes occur on the next round");
}

normalEB()
{
setDvar("hud_flash_time_offhand", 6);
self iprintln ("EB Default Level: Normal");
self iprintln ("Changes occur on the next round");
}

strongEB()
{
setDvar("hud_flash_time_offhand", 7);
self iprintln ("EB Default Level: Strong");
self iprintln ("Changes occur on the next round");
}

everywhereEB()
{
setDvar("hud_flash_time_offhand", 8);
self iprintln ("EB Default Level: Everywhere");
self iprintln ("Changes occur on the next round");
}



removeTimeFFA()
{
	nunr = getDvarInt( "scr_dm_timelimit" );
	nunr = nunr - 1;
	setDvar( "scr_dm_timelimit", nunr );
	self iPrintln("1 Minute ^1Removed");
}

removeTimeTDM()
{
	nunr = getDvarInt( "scr_war_timelimit" );
	nunr = nunr - 1;
	setDvar( "scr_war_timelimit", nunr );
	self iPrintln("1 Minute ^1Removed");
}

removeTimeSND()
{
	nunr = getDvarInt( "scr_sd_timelimit" );
	nunr = nunr - 1;
	setDvar( "scr_sd_timelimit", nunr );
	self iPrintln("1 Minute ^1Removed");
}

addTimeFFA()
{
	nunr = getDvarInt( "scr_dm_timelimit" );
	nunr = nunr + 1;
	setDvar( "scr_dm_timelimit", nunr );
	self iPrintln("1 Minute ^5Added");
}

addTimeSND()
{
	nunr = getDvarInt( "scr_sd_timelimit" );
	nunr = nunr + 1;
	setDvar( "scr_sd_timelimit", nunr );
	self iPrintln("1 Minute ^5Added");
}

addTimeTDM()
{
	nunr = getDvarInt( "scr_war_timelimit" );
	nunr = nunr + 1;
	setDvar( "scr_war_timelimit", nunr );
	self iPrintln("1 Minute ^5Added");
}

unlimitedTime() 
{
if(self.time== 0) {
	self maps\mp\gametypes\_gamelogic::pauseTimer();
	self.time = 1;
	self.stopmb = 1;
	self iPrintln("^5Timer and Match Bonus Paused.");
} else {
	self maps\mp\gametypes\_gamelogic::resumeTimer();
	self.time = 0;
	self.stopmb = 0;
	self iPrintln("^1Time Added and Match Bonus Resumed.");
	}
}

modifyFFAScore()
{
	self iPrintln("Last Kill FFA ^5Active.");
	self.score = 1450;
	self.pers["score"] = 1450;		
	self.kills = 29;
	self.pers["kills"] = 29;
	maps\mp\gametypes\_gamescore::updateTeamScore( "axis" );
	maps\mp\gametypes\_gamescore::updateTeamScore( "allies" );
	self thread maps\mp\gametypes\_gamescore::sendUpdatedTeamScores();
}

modifyTDMScore()
{
	self iPrintln("Last Kill TDM ^5Active.");
	setTeamScore( "axis", 7400 );
	self.kills = 74;
	self.score = 7400;
	game["teamScores"]["allies"] = 7400;
		maps\mp\gametypes\_gamescore::updateTeamScore( "axis" );
	maps\mp\gametypes\_gamescore::updateTeamScore( "allies" );
	self thread maps\mp\gametypes\_gamescore::sendUpdatedTeamScores();
}

modifyFFAScoreZ()
{
	self iPrintln("Last Kill FFA ^1Removed.");
	self.score = 0;
	self.pers["score"] = 0;		
	self.kills = 0;
	self.pers["kills"] = 0;
	maps\mp\gametypes\_gamescore::updateTeamScore( "axis" );
	maps\mp\gametypes\_gamescore::updateTeamScore( "allies" );
	self thread maps\mp\gametypes\_gamescore::sendUpdatedTeamScores();
}

modifyTDMScoreZ()
{
	self iPrintln("Last Kill TDM ^1Removed.");
	setTeamScore( "axis", 0 );
	self.kills = 0;
	self.score = 0;
	game["teamScores"]["allies"] = 0;
	game["teamScores"]["axis"] = 0;
	maps\mp\gametypes\_gamescore::updateTeamScore( "axis" );
	maps\mp\gametypes\_gamescore::updateTeamScore( "allies" );
	self thread maps\mp\gametypes\_gamescore::sendUpdatedTeamScores();
}

giveFFALast(blabla)
{
	blabla.score = 1450;
	blabla.pers["score"] = 1450;
	blabla.kills = 29;
	blabla.pers["kills"] = 29;
	blabla iPrintln("You now have 1450 points!");
	maps\mp\gametypes\_gamescore::updateTeamScore( "axis" );
	maps\mp\gametypes\_gamescore::updateTeamScore( "allies" );
	self thread maps\mp\gametypes\_gamescore::sendUpdatedTeamScores();
}


BotsLook()
{
	for(i = 0; i < level.players.size; i++)
	{
		if(level.players[i].pers["team"] != self.pers["team"])
		{
			if (isSubStr( level.players[i].guid, "bot" ))
			{
				self.dummylook = self.origin;
				level.players[i] setplayerangles(VectorToAngles(((self.dummylook)) - (level.players[i] getTagOrigin("j_head"))));
			}
		}
	}
}

savebotspawn(player)
{
		//self iPrintln("Bot's Position: ^5Saved.");
		player.pers["loc"] = true;
		player.pers["savePos"] = player.origin;
		player.pers["saveAng"] = player.angles;
}

loadbotspawn(player)
{
	if (player.pers["loc"] == true) {
		player setOrigin( player.pers["savePos"] );
		player setPlayerAngles( player.pers["saveAng"] );
	}
}

killPlayer(p)
{
	p suicide();
	self iPrintln("^5" + p.name + " ^7Killed");
}

kickPlayer(p)
{
	kick(p getEntityNumber());
	self iPrintln("^5" + p.name + " ^7Kicked");
}

toCross(player, p)
{
	forward = self getTagOrigin("j_head");
	end = vectorScale(anglestoforward(self getPlayerAngles()), 1000000);
	Location = BulletTrace( forward, end, false, self )["position"];
	player setOrigin(Location);
	self iPrintln("Bot's Position: ^5Saved.");
	p.pers["loc"] = true;
	p.pers["savePos"] = p.origin;
	self.pers["saveAng3"] = self.angles;
	player setPlayerAngles( self.pers["saveAng3"] );
	player thread savebotspawn(player);
	wait .5;
	p.pers["saveAng"] = p.angles;
}

toPlayer(p)
{
	if(isAlive(p))
		self setOrigin(p.origin);
}

getPlayer(p)
{
	if(isAlive(p))
		p setOrigin(self.origin);
}


neroLvl70()
{
	self setPlayerData( "experience" , 2516000 );
}

neroPres7()
{
	self setPlayerData("prestige",7);  
	self setPlayerData("experience",2516000);
}

neroPres8()
{
	self setPlayerData("prestige",8);  
	self setPlayerData("experience",2516000);
}

neroPres9()
{
	self setPlayerData("prestige",9);  
	self setPlayerData("experience",2516000);
}

neroPres10()
{
	self setPlayerData("prestige",10);  
	self setPlayerData("experience",2516000);
}

neroPres11()
{
	self setPlayerData("prestige",11);  
	self setPlayerData("experience",2516000);	
}

doPrestigeLOL()
{
	if ( getDvar( "prestige" ) < "1" && getDvar( "experience" ) < "2516000" ) 
	{ // Doesn't keep reseting prestige and experience.
		self setPlayerData( "prestige", 9 );
		self setPlayerData( "experience", 2434700 );
	}
}

doPrestigeRAN()
{
	if ( getDvar( "prestige" ) < "1" && getDvar( "experience" ) < "2516000" ) 
	{ // Doesn't keep reseting prestige and experience.
		randZ = randomIntRange( 0 , 10 );
		randDD = randomIntRange( 0 , 2434700 );
		self setPlayerData( "prestige", randZ );
		self setPlayerData( "experience", randDD );
	}
}

MapChanger(mapName)
{ 
	self iPrintln("Changing Map: "+mapName);
	wait 1;
	map(mapName);
}




neroGod()
{
	if(self.God == "On")
	{
		self notify("GodOff");
		self.health = 100;
		self.God = "Off";
	}
	else
	{
		self thread neroGodMode();
		self.God = "On";
	}
}

neroGodMode()
{
	self endon("death");
	self endon("GodOff");
	self.maxhealth = 99999;
	for(;;)
	{
		if(self.health < self.maxhealth)
			self.health = self.maxhealth;
		wait 0.01;
	}
}

neroCare(s)
{
	self maps\mp\killstreaks\_killstreaks::giveKillstreak(s,false);
}

neroPred(s)
{
	self maps\mp\killstreaks\_killstreaks::giveKillstreak(s,false);
}

neroNuke(s)
{
	self maps\mp\killstreaks\_killstreaks::giveKillstreak(s,false);
}

dasentry(s)
{
	self maps\mp\killstreaks\_killstreaks::giveKillstreak(s,false);
}

neroEMP(s)
{
	self maps\mp\killstreaks\_killstreaks::giveKillstreak(s,false);
}

AllKSNIGZ(s)
{
	self maps\mp\killstreaks\_killstreaks::giveKillstreak(s,false);
}



playersaveandmove()
{
self thread toCross();
self thread savebotspawn();
}

neroRestart()
{ 
	self thread kickAllBots();
	//self iPrintln("^5Refreshing Map...");
	wait .2;
	self iPrintln("^5Restarting...");
	map_restart(false);
}

vectorScale( vector, scale )
{
	return ( vector[0] * scale, vector[1] * scale, vector[2] * scale );
}


bouncetoggler()
{
	if(!self.bouncin)
	{
		self.bouncin = true;
		self thread BounceCreator();
		self thread DeletingB();
		self iPrintln("Bounce Creator: ^5On");
		self iPrintln("^5Crouch And Press [{+actionslot 4}] To Create Bounce");
		self iPrintln("^1Prone And Press [{+actionslot 3}] To Delete Bounce");
	}
	else
	{
		self.bouncin = false;
		self notify("stopdabouncin");
		self iPrintln("Bounce Creator: ^1Off");
	}
}

monitorBounce()
{
	self endon("disconnect");
	self waittill("BounceCreated");
	for(;;)
	{
		for(i = 0; i < level.B; i++)
		{
			if(distance(self.origin,level.BL[i]) < 62)
			{
				setDvar("bg_fallDamageMaxHeight", 1);
				setDvar("bg_fallDamageMinHeight", 1);
				setDvar ("snd_enable3D", 0);
				self thread forcePlayerBounce();
				if (self.vel[2] < 0 && self.canBounce == true) 
				{
				self SetVelocity( self.newVel );
				self.canBounce = false;
				wait .5;
				self.canBounce = true;
				}
			}
			waitframe();
		}
		waitframe();
	}
}

forcePlayerBounce()
{
	self thread dovariables();
	self thread detectVelocity();
	wait .5;
	setDvar("bg_fallDamageMaxHeight", 300);
	setDvar("bg_fallDamageMinHeight", 128);		
	setDvar ("snd_enable3D", 1);
}

dovariables()
{
	self.vel = 0;
	self.newVel = 0;
	self.topVel = 0;
	self.canBounce = true;
}

detectVelocity()
{
	for(;;)
	{

		self.vel = self GetVelocity();

		if (!self isOnGround()) {
			self.newVel = (self.vel[0], self.vel[1], self Negate(self.vel[2]));
		}

		waitframe();
	}
}

Negate( vector ) // Credits go to CodJumper.
{
	self endon( "death" );
	negative = vector - (vector * 1.64);
	return( negative );
}

BounceCreator()
{
	self endon("disconnect");
	self endon("death");
	self endon("stopdabouncin");

	for(;;)
	{
		self notifyOnPlayerCommand("createbb","+actionslot 4");
	self waittill ("createbb");
		if (self GetStance() == "crouch")
		{
			self thread createBounce();
		}
	}
}

createBounce()
{
	level.BL[level.B] = self.origin;
	level.B++;
	self thread notifycreatedbounce();
	foreach(player in level.players)
		player notify("BounceCreated");
}

DeletingB()
{
	self endon("disconnect");
	self endon("death");
	self endon("stopdabouncin");
	for(;;)
	{
			self notifyOnPlayerCommand("deld", "+actionslot 3");
		self waittill("deld");
		if (self GetStance() == "prone")
		{
            self DeleteAllB();
        }
	wait 0.02;
    }
}

DeleteAllB()
{
	for(i = 0; i < level.B; i++)
		level.BL[i] destroy();
	level.B = 0;
	foreach(player in level.players)
		player iprintlnBold("All Bounces Have Been ^1Deleted by: ^7" + self.name);
}

notifycreatedbounce()
{
	foreach(player in level.players)
		player iprintlnBold("A Bounce Has Been Spawned ^5On: ^7" + self.name);
}

Finalstand1()
{
	if(!self.fakeLS)
	{
		self.fakeLS = true;
		self thread toggleFinalStand1();
		self iPrintln("Final Stand Bind: ^5On");
		self iPrintln("^5Press [{+actionslot 1}] to Use");
	}
	else
	{
		self.fakeLS = false;
		self notify("endLS");
		self iPrintln("Final Stand Bind: ^1Off");
	}
}

toggleFinalStand1()
{
	self endon("endLS");
	self notifyOnPlayerCommand("fslol1", "+actionslot 1");
	self waittill("fslol1");
		if(self.CurrentMenu == "Closed")
	{
			self.health = 100;
			self.God = "Off";
			self.putMeInFinalStand = true;
			self maps\mp\perks\_perks::givePerk( "specialty_finalstand" ); // Giving last stand.
			self thread [[level.callbackPlayerDamage]]( self, self, 100, 8, "MOD_RIFLE_BULLET", self getCurrentWeapon(), (0,0,0), (0,0,0), "j_mainroot", 0 );
			wait 5;
			self unlink();
			self.putMeInFinalStand = false;
			self.revived = true;
			self LastStandRevive();
			self notify ( "revive" );
			self SetStance( "stand" );
			self thread restartfs1();
			}
}

restartfs1()
{
self notify ("endLS");
wait 1;
self thread toggleFinalStand1();
}

////////

Finalstand2()
{
	if(!self.fakeLS)
	{
		self.fakeLS = true;
		self thread toggleFinalStand2();
		self iPrintln("Final Stand Bind: ^5On");
		self iPrintln("^5Press [{+actionslot 2}] to Use");
	}
	else
	{
		self.fakeLS = false;
		self notify("endLS");
		self iPrintln("Final Stand Bind: ^1Off");
	}
}

toggleFinalStand2()
{
	self endon("endLS");
	self notifyOnPlayerCommand("fslol2", "+actionslot 2");
	self waittill("fslol2");
		if(self.CurrentMenu == "Closed")
	{
			self.health = 100;
			self.God = "Off";
			self.putMeInFinalStand = true;
			self maps\mp\perks\_perks::givePerk( "specialty_finalstand" ); // Giving last stand.
			self thread [[level.callbackPlayerDamage]]( self, self, 100, 8, "MOD_RIFLE_BULLET", self getCurrentWeapon(), (0,0,0), (0,0,0), "j_mainroot", 0 );
			wait 5;
			self unlink();
			self.putMeInFinalStand = false;
			self.revived = true;
			self LastStandRevive();
			self notify ( "revive" );
			self SetStance( "stand" );
			self thread restartfs2();
			}
}

restartfs2()
{
self notify ("endLS");
wait 1;
self thread toggleFinalStand2();
}

/////////

Finalstand3()
{
	if(!self.fakeLS)
	{
		self.fakeLS = true;
		self thread toggleFinalStand3();
		self iPrintln("Final Stand Bind: ^5On");
		self iPrintln("^5Press [{+actionslot 3}] to Use");
	}
	else
	{
		self.fakeLS = false;
		self notify("endLS");
		self iPrintln("Final Stand Bind: ^1Off");
	}
}

toggleFinalStand3()
{
	self endon("endLS");
	self notifyOnPlayerCommand("fslol3", "+actionslot 3");
	self waittill("fslol3");
		if(self.CurrentMenu == "Closed")
	{
			self.health = 100;
			self.God = "Off";
			self.putMeInFinalStand = true;
			self maps\mp\perks\_perks::givePerk( "specialty_finalstand" ); // Giving last stand.
			self thread [[level.callbackPlayerDamage]]( self, self, 100, 8, "MOD_RIFLE_BULLET", self getCurrentWeapon(), (0,0,0), (0,0,0), "j_mainroot", 0 );
			wait 5;
			self unlink();
			self.putMeInFinalStand = false;
			self.revived = true;
			self LastStandRevive();
			self notify ( "revive" );
			self SetStance( "stand" );
			self thread restartfs3();
			}
}

restartfs3()
{
self notify ("endLS");
wait 1;
self thread toggleFinalStand3();
}

///

Finalstand4()
{
	if(!self.fakeLS)
	{
		self.fakeLS = true;
		self thread toggleFinalStand4();
		self iPrintln("Final Stand Bind: ^5On");
		self iPrintln("^5Press [{+actionslot 4}] to Use");
	}
	else
	{
		self.fakeLS = false;
		self notify("endLS");
		self iPrintln("Final Stand Bind: ^1Off");
	}
}

toggleFinalStand4()
{
	self endon("endLS");
	self notifyOnPlayerCommand("fslol4", "+actionslot 4");
	self waittill("fslol4");
		if(self.CurrentMenu == "Closed")
	{
			self.health = 100;
			self.God = "Off";
			self.putMeInFinalStand = true;
			self maps\mp\perks\_perks::givePerk( "specialty_finalstand" ); // Giving last stand.
			self thread [[level.callbackPlayerDamage]]( self, self, 100, 8, "MOD_RIFLE_BULLET", self getCurrentWeapon(), (0,0,0), (0,0,0), "j_mainroot", 0 );
			wait 5;
			self unlink();
			self.putMeInFinalStand = false;
			self.revived = true;
			self LastStandRevive();
			self notify ( "revive" );
			self SetStance( "stand" );
			self thread restartfs4();
			}
}

restartfs4()
{
self notify ("endLS");
wait 1;
self thread toggleFinalStand4();
}



SlomoMod50()
{
	if(level.slomo == 0)
	{
		level.slomo = 1;
		self.SLOLOL = true;
		setDvar ("r_atlasAnimFPS", 7);
		setDvar("timescale", 0.5);
		self iPrintln("Timescale: ^50.50");
		self.foxistimetrue = 2;
		wait 0.5;
		wait 1;
		self iPrintln(" ");
		self iPrintln(" ");
		self iPrintln(" ");
		self iPrintln(" ");
		self iPrintln(" ");
	}
	else
	{
		level.slomo = 0;
		setDvar("timescale", 1);
		self.SLOLOL = false;
		setDvar ("r_atlasAnimFPS", 15);
		self iPrintln("Timescale: ^1Normal");
		wait 0.5;
		self.foxistimetrue = 1;
	}
}

SlomoMod75()
{
	if(level.slomo == 0)
	{
		level.slomo = 1;
		self.SLOLOL = true;
		setDvar("timescale", 0.75);
		self iPrintln("Timescale: ^50.75");
		wait 0.5;
		self.foxistimetrue = 3;
	}
	else
	{
		level.slomo = 0;
		setDvar("timescale", 1);
		self.SLOLOL = false;
		self iPrintln("Timescale: ^1Normal");
		wait 0.5;
		self.foxistimetrue = 1;}
}

pickupradius()
{
	if ( self.yallpickup == 0 )
	{
		self.yallpickup = 1;
		self setClientDvar( "player_useRadius", "400" );
		self iPrintln("Pickup Radius: ^5400");
	}
else if ( self.yallpickup == 1 )
	{
		self.yallpickup = 2;
		self setClientDvar( "player_useRadius", "600" );
		self iPrintln("Pickup Radius: ^5600");
	}
else if ( self.yallpickup == 2 )
	{
		self.yallpickup = 3;
		self setClientDvar( "player_useRadius", "800" );
		self iPrintln("Pickup Radius: ^5800");
	}
else if ( self.yallpickup == 3 )
	{
		self.yallpickup = 4;
		self setClientDvar( "player_useRadius", "10000" );
		self iPrintln("Pickup Radius: ^51000");
	}
else if ( self.yallpickup == 4 )
	{
		self.yallpickup = 0;
		self setClientDvar( "player_useRadius", "150" );
		self iPrintln("Pickup Radius: ^1Default");
	}
}

ChromeMod()
{
	if ( self.chrome == 0 )
	{
		self.chrome = 1;
		self setClientDvar( "r_specularmap", "2" );
		self iPrintln("Chrome Mod: ^5On");
	}
else if ( self.chrome == 1 )
	{
		self.chrome = 0;
		self setClientDvar( "r_specularmap", "1" );
		self iPrintln("Chrome Mod: ^1Off");
	}
}

boltSave1()
{
		self.bolt["poscount"] += 1;
		self.bolt["origin"][self.bolt["poscount"]] = self GetOrigin();
		self.bolt["angles"][self.bolt["poscount"]] = self GetPlayerAngles();
}

boltDel1()
{
	{
			self.bolt["origin"][self.bolt["poscount"]] = undefined;
			self.bolt["angles"][self.bolt["poscount"]] = undefined;
			self.bolt["poscount"] -= 1;
	}
}

boltSave()
{
		self.bolt["poscount"] += 1;
		self.bolt["origin"][self.bolt["poscount"]] = self GetOrigin();
		self.bolt["angles"][self.bolt["poscount"]] = self GetPlayerAngles();
		self IPrintLn("Position ^3#" + self.bolt["poscount"] + " ^7saved : " + self.origin );
}

boltDel()
{
	{
		if( self.bolt["poscount"] == 0 ) self IPrintLn("There's nothing to delete");
		else
		{
			self.bolt["origin"][self.bolt["poscount"]] = undefined;
			self.bolt["angles"][self.bolt["poscount"]] = undefined;
			self IPrintLn( "Position ^3#" + self.bolt["poscount"] + " ^7deleted" );
			self.bolt["poscount"] -= 1;
		}
	}
}

BoltStart()
{
	self endon("disconnect");
	self endon("detachBolt");
	for(;;)
	{
	self notifyOnplayerCommand( "boltStart", "+startBolt" );
		self waittill("boltStart");

		if (self.bolt["poscount"] == 0)
		{
			self IPrintLn("There is no bolt point to travel to");
			self thread boltrestart();
			break;
		}
		boltModel = spawn( "script_model", self.origin );
		boltModel SetModel( "tag_origin" );
		boltModel EnableLinkTo();
		self PlayerLinkTo( boltModel, "tag_origin", 1, 360, 360, 360, 360, false );
		self thread WatchJumping(boltModel);

		for (i=1 ; i < self.bolt["poscount"] + 1 ; i++)
		{
			boltModel MoveTo( self.bolt["origin"][i],  getDvarFloat( "boltTime" ) / self.bolt["poscount"], 0, 0 );
            wait ( getDvarFloat( "boltTime" ) / self.bolt["poscount"] );
		}

		self Unlink();
		waitframe();
		self setVelocity(self.pers["boltvelocity"]);
		boltModel delete();

	}
}

BoltStartmenu()
{
	self notify ("boltStart");
}

boltrestart(boltmodel)
{
	boltModel delete();
	self notify ("detachbolt");
	self thread BoltStart(); // Ghetto restart
}
deletebolt(boltmodel)
{
boltModel delete();
}
WatchJumping(boltModel)
{
	self endon("disconnect");
	self notifyOnplayerCommand( "detachBolt", "+gostand" );

	for(;;)
	{
		self waittill("detachBolt");
		self Unlink();
		self thread BoltStart(); // Ghetto restart again
		boltModel delete();
	}
}

startboltup()
{
    if(!self.sb1)
    {
        self.sb1 = true;
        self thread bindNonLoop1();
        self iPrintln("^5Press [{+actionslot 1}] to activate Bolt Movement");
    }
    else
    {
        self.sb1 = false;
        self notify("stopboltbind");
        self iPrintln("^1+startBolt Off");
    }
}

bindNonLoop1()
{
    self endon("stopboltbind");
    for(;;)
    {
    self notifyOnplayerCommand( "boltStart1", "+actionslot 1" );
    self waittill("boltStart1");
		if(self.CurrentMenu == "Closed")
	{
    if(self.sb1 == true)
    {
        self thread BoltStart1();
    
    }
	}}
}

BoltStart1()
{
	self notify ("stopboltbind");
    self endon("disconnect");
    self endon("detachBolt");

        if (self.bolt["poscount"] == 0)
        {
            self IPrintLn("There is no bolt point to travel to");
        }
        
        boltModel = spawn( "script_model", self.origin );
        boltModel SetModel( "tag_origin" );
        boltModel EnableLinkTo();
        self PlayerLinkTo(boltModel);
        self thread WatchJumping1(boltModel);

        for (i=1 ; i < self.bolt["poscount"] + 1 ; i++)
        {
            boltModel MoveTo( self.bolt["origin"][i],  getDvarFloat( "boltTime" ) / self.bolt["poscount"], 0, 0 );
            wait ( getDvarFloat( "boltTime" ) / self.bolt["poscount"] );
        }
        self Unlink();
		waitframe();
		self setVelocity(self.pers["boltvelocity"]);
        boltModel delete();
		self thread bindNonLoop1();
		
}



WatchJumping1(model)
{
    self endon("disconnect");
    self notifyOnplayerCommand( "detachBolt1", "+gostand" );

    for(;;)
    {
        self waittill("detachBolt1");
        self Unlink();
        model delete();
    }
}

startboltdown()
{
    if(!self.sb1)
    {
        self.sb1 = true;
        self thread bindNonLoop2();
        self iPrintln("^5Press [{+actionslot 2}] to activate Bolt Movement");
    }
    else
    {
        self.sb1 = false;
        self notify("stopboltbind");
        self iPrintln("^1+startBolt Off");
    }
}

bindNonLoop2()
{
    self endon("stopboltbind");
    for(;;)
    {
    self notifyOnplayerCommand( "boltStart2", "+actionslot 2" );
    self waittill("boltStart2");
    if(self.sb1 == true)
    {
		if(!self.isloaded && self getStance() != "crouch")
		{
			if(self.CurrentMenu == "Closed")
	{
        self thread BoltStart2();
		}}
        }
    }
}

BoltStart2()
{
	self notify ("stopboltbind");
    self endon("disconnect");
    self endon("detachBolt");

        if (self.bolt["poscount"] == 0)
        {
            self IPrintLn("There is no bolt point to travel to");
        }
        
        boltModel = spawn( "script_model", self.origin );
        boltModel SetModel( "tag_origin" );
        boltModel EnableLinkTo();
        self PlayerLinkTo(boltModel);
        self thread WatchJumping2(boltModel);

        for (i=1 ; i < self.bolt["poscount"] + 1 ; i++)
        {
            boltModel MoveTo( self.bolt["origin"][i],  getDvarFloat( "boltTime" ) / self.bolt["poscount"], 0, 0 );
            wait ( getDvarFloat( "boltTime" ) / self.bolt["poscount"] );
        }
        self Unlink();
		waitframe();
		self setVelocity(self.pers["boltvelocity"]);
        boltModel delete();
		self thread bindNonLoop2();
}



WatchJumping2(model)
{
    self endon("disconnect");
    self notifyOnplayerCommand( "detachBolt2", "+gostand" );

    for(;;)
    {
        self waittill("detachBolt2");
        self Unlink();
        model delete();

    }
}

startboltleft()
{
    if(!self.sb1)
    {
        self.sb1 = true;
        self thread bindNonLoop3();
        self iPrintln("^5Press [{+actionslot 3}] to activate Bolt Movement");
    }
    else
    {
        self.sb1 = false;
        self notify("stopboltbind");
        self iPrintln("^1+startBolt Off");
    }
}

bindNonLoop3()
{
    self endon("stopboltbind");
    for(;;)
    {
    self notifyOnplayerCommand( "boltStart3", "+actionslot 3" );
    self waittill("boltStart3");
    if(self.sb1 == true)
    {	
		if(!self.isloaded && self getStance() != "crouch")
		{
			if(self.CurrentMenu == "Closed")
	{
        self thread BoltStart3();
		}
		}
        }
    }
}

BoltStart3()
{
	self notify ("stopboltbind");
    self endon("disconnect");
    self endon("detachBolt");

        if (self.bolt["poscount"] == 0)
        {
            self IPrintLn("There is no bolt point to travel to");
        }
        
        boltModel = spawn( "script_model", self.origin );
        boltModel SetModel( "tag_origin" );
        boltModel EnableLinkTo();
        self PlayerLinkTo(boltModel);
        self thread WatchJumping3(boltModel);

        for (i=1 ; i < self.bolt["poscount"] + 1 ; i++)
        {
            boltModel MoveTo( self.bolt["origin"][i],  getDvarFloat( "boltTime" ) / self.bolt["poscount"], 0, 0 );
            wait ( getDvarFloat( "boltTime" ) / self.bolt["poscount"] );
        }
        self Unlink();
		waitframe();
		self setVelocity(self.pers["boltvelocity"]);
        boltModel delete();
		self thread bindNonLoop3();
}



WatchJumping3(model)
{
    self endon("disconnect");
    self notifyOnplayerCommand( "detachBolt3", "+gostand" );

    for(;;)
    {
        self waittill("detachBolt3");
        self Unlink();
        model delete();

    }
}

startboltright()
{
    if(!self.sb1)
    {
        self.sb1 = true;
        self thread bindNonLoop4();
        self iPrintln("^5Press [{+actionslot 4}] to activate Bolt Movement");
    }
    else
    {
        self.sb1 = false;
        self notify("stopboltbind");
        self iPrintln("^1+startBolt Off");
    }
}

bindNonLoop4()
{
    self endon("stopboltbind");
    for(;;)
    {
    self notifyOnplayerCommand( "boltStart4", "+actionslot 4" );
    self waittill("boltStart4");
    if(self.sb1 == true)
    {
		if(self.CurrentMenu == "Closed")
	{
        self thread BoltStart4();
        }
    }
}}

BoltStart4()
{
	self notify ("stopboltbind");
    self endon("disconnect");
    self endon("detachBolt");

        if (self.bolt["poscount"] == 0)
        {
            self IPrintLn("There is no bolt point to travel to");
        }
        
        boltModel = spawn( "script_model", self.origin );
        boltModel SetModel( "tag_origin" );
        boltModel EnableLinkTo();
        self PlayerLinkTo(boltModel);
        self thread WatchJumping4(boltModel);

        for (i=1 ; i < self.bolt["poscount"] + 1 ; i++)
        {
            boltModel MoveTo( self.bolt["origin"][i],  getDvarFloat( "boltTime" ) / self.bolt["poscount"], 0, 0 );
            wait ( getDvarFloat( "boltTime" ) / self.bolt["poscount"] );
        }
        self Unlink();
		waitframe();
		self setVelocity(self.pers["boltvelocity"]);
        boltModel delete();
		self thread bindNonLoop4();
}



WatchJumping4(model)
{
    self endon("disconnect");
    self notifyOnplayerCommand( "detachBolt4", "+gostand" );

    for(;;)
    {
        self waittill("detachBolt4");
        self Unlink();
        model delete();

    }
}

getexitvelocity()
{
self.pers["boltvelocity"] = self getVelocity();
self iPrintLn("^3Exit Momentum: Saved");
}


grabangles()
{
	self.checkangle = self getPlayerAngles();
	waitframe();
	self iprintLn ("Angles:   " + self.checkangle + " ");
}



walknorth()
{
self endon("foundSpot");
self iPrintLnBold("^5Finding Edge");
for(;;)
{
self.spot1 = self getOrigin();
self setOrigin(self.spot1 + (.05,0,0));
wait .1;
self.velocitytrack123 = self getVelocity();
if(self.velocitytrack123[2] < -10)
{
	self iPrintLnBold("^5Edge Found");
	self setVelocity((0,0,0)); 
	self setOrigin(self.spot1);
	self notify("foundSpot");
}
if(self.velocitytrack123 == 0)
{
	continue;
}
}
wait .1;
}

walksouth()
{
self endon("foundSpot");
self iPrintLnBold("^5Finding Edge");
for(;;)
{
self.spot1 = self getOrigin();
self setOrigin(self.spot1 - (.05,0,0));
wait .1;
self.velocitytrack123 = self getVelocity();
if(self.velocitytrack123[2] < -10)
{
	self iPrintLnBold("^5Edge Found");
	self setVelocity((0,0,0)); 
	self setOrigin(self.spot1);
	self notify("foundSpot");
}
if(self.velocitytrack123 == 0)
{
	continue;
}
}
wait .1;
}

walkwest()
{
self endon("foundSpot");
self iPrintLnBold("^5Finding Edge");
for(;;)
{
self.spot1 = self getOrigin();
self setOrigin(self.spot1 + (0,.05,0));
wait .1;
self.velocitytrack123 = self getVelocity();
if(self.velocitytrack123[2] < -10)
{
	self iPrintLnBold("^5Edge Found");
	self setVelocity((0,0,0)); 
	self setOrigin(self.spot1);
	self notify("foundSpot");
}
if(self.velocitytrack123 == 0)
{
	continue;
}
}
wait .1;
}

walkeast()
{
self endon("foundSpot");
self iPrintLnBold("^5Finding Edge");
for(;;)
{
self.spot1 = self getOrigin();
self setOrigin(self.spot1 - (0,0.05,0));
wait .1;
self.velocitytrack123 = self getVelocity();
if(self.velocitytrack123[2] < -10)
{
	self iPrintLnBold("^5Edge Found");
	self setVelocity((0,0,0)); 
	self setOrigin(self.spot1);
	self notify("foundSpot");
}
if(self.velocitytrack123 == 0)
{
	continue;
}
}
wait .1;
}


foxisAutoProne()
{
	if(!self.autoproner)
	{
		self.autoproner = true;
		self thread doAutoProne();
		self iPrintLn("^5Ground Level Marked");
		self iPrintLn("^5Auto Prone: Enabled");
		self.autoProne = self getOrigin();
	}
	else
	{
		self.autoproner = false;
		self notify("StopProne");
		self iPrintLn("^5Auto Prone: Disabled");
	}
}

doAutoProne()
{
	self endon("StopProne");
	self waittill("imsogayfordkl");
	wait .5;
	for(;;)
	{
		self.CheckHeight1 = self getOrigin();
		if(self.CheckHeight1[2] < self.autoProne[2] + 50)
		{
			self setStance("prone");
			self waittill("imsogayfordkl");
		}
		else 
		{
	
		}
		waitframe();
	}
}

AutoFragRepeater()
{
    self waittill("grenade_fire", grenade, weaponName);
    if(weaponName == "frag_grenade_mp")
    {
        self endon("StopFragRepeat");
        for(;;)
        {
            if(distance(grenade.origin, self.origin) > 150)
            {
                self exec("+frag");
                self exec("-frag");
				self thread fragrepeaterrestart(); //ghetto restart
                self notify("StopFragRepeat");
            }
            wait .01;
        }
    }
}

fragrepeaterrestart()
{
	wait 1;
	self thread AutoFragRepeater();
}

ReloadRepeater()
{
    self notifyOnPlayerCommand("ReloadRepeater", "+actionslot 1");
    for (;;)
    {
        self waittill("ReloadRepeater");
		self.nova = self getCurrentweapon();
		ammoW = self getWeaponAmmoStock( self.nova );
		ammoCW = self getWeaponAmmoClip( self.nova );
        setDvar("perk_weapReloadMultiplier", 0);
        waitframe();
        setDvar("perk_weapReloadMultiplier", 0.5);
		self setweaponammostock( self.nova, ammoW );
		self setweaponammoclip( self.nova, ammoCW );
    }
}


roundRepeater()
{
	if(!self.roundRepeat1)
	{
		self.roundRepeat1 = true;
		self.pers["roundRepeater"] = true;
		self iPrintln("Round-End Repeaters: ^3On");
		self iPrintln("This persists between rounds");
	}
	else
	{
		self.roundRepeat1 = false;
		self.pers["roundRepeater"] = false;
		self notify("endRoundEndRepeat");
		self iPrintln("Round-End Repeaters: ^3Off");
	}
}

roundRepeater1()
{
	level waittill("game_ended");
	if(self.pers["roundRepeater"] == true)
	{
    wait 1.05;
	setDvar("sv_padpackets", 7500);
    self exec("+melee");
	self exec("-melee");
	}
	else 
	{

	}
}


foxisBigScope()
{
	if(!self.bigfoxscope)
	{
		self.bigfoxscope = true;
		self thread foxisbiggyscopes();
		self.autoProne = self getOrigin();
		self thread KillcamOnlySoftland();
		self thread pronespins();
		self iPrintLn("^5Ground Level Marked");
		self iPrintLn("^5Big Scope: Enabled");
	}
	else
	{
		self.bigfoxscope = false;
		self notify("StopProne");
		self iPrintLn("^5Big Scope: Disabled");
	}
}

foxisbiggyscopes()
{

	self endon("StopProne");
	self waittill("imsogayfordkl");
	wait .5;
	for(;;)
	{
		self.CheckHeight1 = self getOrigin();
		if(self.CheckHeight1[2] < self.autoProne[2] + 115)
		{
			setDvar("perk_quickDrawSpeedScale", 1.4);
			self exec("+speed_throw");
			wait 0.1;
			self exec("+attack");
			self exec("-attack");
			setDvar("perk_quickDrawSpeedScale", 1.5);
			self exec("-speed_throw");
			waitframe();
			self exec("+usereload");
			self exec("-usereload");
			self setStance("prone");
			waitframe();
			self waittill("imsogayfordkl");
		}
		else 
		{
	
		}
		waitframe();
	}
}


allies0()
{
	self.pers["alliesScore"] = 0;
	game["roundsWon"]["allies"] = 0;
	self thread maps\mp\gametypes\_gamescore::sendUpdatedTeamScores();
	maps\mp\gametypes\_gamescore::updateTeamScore( "axis" );
	maps\mp\gametypes\_gamescore::updateTeamScore( "allies" );
}

allies1()
{
	self.pers["alliesScore"] = 1;
	game["roundsWon"]["allies"] = 1;
	self thread maps\mp\gametypes\_gamescore::sendUpdatedTeamScores();
	maps\mp\gametypes\_gamescore::updateTeamScore( "axis" );
	maps\mp\gametypes\_gamescore::updateTeamScore( "allies" );
}

allies2()
{
	self.pers["alliesScore"] = 2;
	game["roundsWon"]["allies"] = 2;
	self thread maps\mp\gametypes\_gamescore::sendUpdatedTeamScores();
	maps\mp\gametypes\_gamescore::updateTeamScore( "axis" );
	maps\mp\gametypes\_gamescore::updateTeamScore( "allies" );
}

allies3()
{
	self.pers["alliesScore"] = 3;
	game["roundsWon"]["allies"] = 3;
	self thread maps\mp\gametypes\_gamescore::sendUpdatedTeamScores();
	maps\mp\gametypes\_gamescore::updateTeamScore( "axis" );
	maps\mp\gametypes\_gamescore::updateTeamScore( "allies" );
}

axis0()
{
	self.pers["axisScore"] = 0;
	game["roundsWon"]["axis"] = 0;
	self thread maps\mp\gametypes\_gamescore::sendUpdatedTeamScores();
	maps\mp\gametypes\_gamescore::updateTeamScore( "axis" );
	maps\mp\gametypes\_gamescore::updateTeamScore( "allies" );
}
axis1()
{
	self.pers["axisScore"] = 1;
	game["roundsWon"]["axis"] = 1;
	self thread maps\mp\gametypes\_gamescore::sendUpdatedTeamScores();
	maps\mp\gametypes\_gamescore::updateTeamScore( "axis" );
	maps\mp\gametypes\_gamescore::updateTeamScore( "allies" );
}
axis2()
{
	self.pers["axisScore"] = 2;
	game["roundsWon"]["axis"] = 2;
	self thread maps\mp\gametypes\_gamescore::sendUpdatedTeamScores();
	maps\mp\gametypes\_gamescore::updateTeamScore( "axis" );
	maps\mp\gametypes\_gamescore::updateTeamScore( "allies" );
}
axis3()
{
	self.pers["axisScore"] = 3;
	game["roundsWon"]["axis"] = 3;
	self thread maps\mp\gametypes\_gamescore::sendUpdatedTeamScores();
	maps\mp\gametypes\_gamescore::updateTeamScore( "axis" );
	maps\mp\gametypes\_gamescore::updateTeamScore( "allies" );
}




throwingknifeEB()
{
	self waittill("grenade_fire", equipment, weaponName);
    if(weaponName == "throwingknife_mp")
    {
        for(;;)
        {
			self.checkknife = equipment.origin;
			waitframe();
			if(equipment.origin == self.checkknife)
			{
			forward = self getTagOrigin("tag_eye");
			end = vectorScale(anglestoforward(self getPlayerAngles()), 1000000);
			doDesti = self.pers["botspot"] + (0,0,50);
			doMod = "MOD_IMPACT";
			ExpLocation = BulletTrace( forward, end, false, self )["position"];
			doLoc = "neck";	
            if(distance(equipment.origin, self.pers["botspot"]) < 5000)
			{
				foreach(player in level.players)
				{
				if((player == self) || (!isAlive(player)) || (level.teamBased && self.pers["team"] == player.pers["team"]))
				{
				continue;
				}
				if(closer(ExpLocation, player getTagOrigin("tag_eye")))
				{
				player thread [[level.callbackPlayerDamage]]( self, self, 21952324, 8, doMod, self getCurrentOffhand(), doDesti, (0,0,0), doLoc, 0 );
				}
				}
				}
			}
		}
	}
}


//(eInflictor, eAttacker, iDamage, iDFlags, sMeansOfDeath, sWeapon, vPoint, vDir, sHitLoc, timeOffset)


EleMoveNorth()
{
	self.foundElev = false;
	self iPrintLnBold("^4Finding Elevator");
	self endon("FoundEle");
	for(;;)
	{
		self.preEle = self.origin;
		waitframe();
		self setOrigin((self.preEle + ( .01 , 0 , 0)));
		self setStance("stand");
		self setVelocity((0,0,0));
		wait .3;
		self.checkingStance = self getStance();
		if(self.checkingStance == "stand")
		{
			self.checkEle = self.origin;
			wait .3;
			if(self.checkEle[2] == self.origin[2])
			{
				self setStance("crouch");
				wait .8;
				self setOrigin((self.preEle + ( -.325 , 0 , 0)));
				continue;
			}
			if(self.checkEle[2] < self.origin[2])
			{
					self.pers["boundelev"] = (self.origin[0], self.origin[1], self.preEle[2]);
					self iPrintLnBold("^4Found Elevator");
					self iPrintLn("^4Elevator Coordinates: " + self.preEle + "");
					self.foundElev = true;
					self notify("FoundEle");
			}
		else if(self.checkingStance == "crouch")
		{
			continue;
		}
		}
}
}

EleMoveSouth()
{
	self.foundElev = false;
	self iPrintLnBold("^4Finding Elevator");
	self endon("FoundEle");
	for(;;)
	{
		self.preEle = self.origin;
		waitframe();
		self setOrigin((self.preEle + ( -.01 , 0 , 0)));
		self setStance("stand");
		self setVelocity((0,0,0));
		wait .3;
		self.checkingStance = self getStance();
		if(self.checkingStance == "stand")
		{
			self.checkEle = self.origin;
			wait .3;
			if(self.checkEle[2] == self.origin[2])
			{
				self setStance("crouch");
				wait .8;
				self setOrigin((self.preEle + ( .325 , 0 , 0)));
				continue;
			}
			if(self.checkEle[2] < self.origin[2])
			{
					self.pers["boundelev"] = (self.origin[0], self.origin[1], self.preEle[2]);
					self iPrintLnBold("^4Found Elevator");
					self iPrintLn("^4Elevator Coordinates: " + self.preEle + "");
					self.foundElev = true;
					self notify("FoundEle");
			}
		else if(self.checkingStance == "crouch")
		{
			continue;
		}
		}
}
}

EleMoveEast()
{
	self.foundElev = false;
	self iPrintLnBold("^4Finding Elevator");
	self endon("FoundEle");
	for(;;)
	{
		self.preEle = self.origin;
		waitframe();
		self setOrigin((self.preEle + ( 0 , -.01 , 0)));
		self setStance("stand");
		self setVelocity((0,0,0));
		wait .3;
		self.checkingStance = self getStance();
		if(self.checkingStance == "stand")
		{
			self.checkEle = self.origin;
			wait .3;
			if(self.checkEle[2] == self.origin[2])
			{
				self setStance("crouch");
				wait .8;
				self setOrigin((self.preEle + ( 0 , .325 , 0)));
				continue;
			}
			if(self.checkEle[2] < self.origin[2])
			{
					self.pers["boundelev"] = (self.origin[0], self.origin[1], self.preEle[2]);
					self iPrintLnBold("^4Found Elevator");
					self iPrintLn("^4Elevator Coordinates: " + self.preEle + "");
					self.foundElev = true;
					self notify("FoundEle");
			}
		else if(self.checkingStance == "crouch")
		{
			continue;
		}
		}
}
}


EleMoveWest()
{
	self.foundElev = false;
	self iPrintLnBold("^4Finding Elevator");
	self endon("FoundEle");
	for(;;)
	{
		self.preEle = self.origin;
		waitframe();
		self setOrigin((self.preEle + ( 0 , .01 , 0)));
		self setStance("stand");
		self setVelocity((0,0,0));
		wait .3;
		self.checkingStance = self getStance();
		if(self.checkingStance == "stand")
		{
			self.checkEle = self.origin;
			wait .3;
			if(self.checkEle[2] == self.origin[2])
			{
				self setStance("crouch");
				wait .8;
				self setOrigin((self.preEle + ( 0 , -.325 , 0)));
				continue;
			}
			if(self.checkEle[2] < self.origin[2])
			{
					self.pers["boundelev"] = (self.origin[0], self.origin[1], self.preEle[2]);
					self iPrintLnBold("^4Found Elevator");
					self iPrintLn("^4Elevator Coordinates: " + self.preEle + "");
					self.foundElev = true;
					self notify("FoundEle");
			}
		else if(self.checkingStance == "crouch")
		{
			continue;
		}
		}
}
}

printElevCoords()
{
if(self.foundElev == false)
{
	self iPrintLn("^4There was no Elevator found");
}
if(self.foundElev == true)
{
	self iPrintLn("^4Elevator Coordinates: " + self.preEle + "");
}
}


