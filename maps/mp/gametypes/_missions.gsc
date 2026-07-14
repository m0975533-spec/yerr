#include maps\mp\gametypes\SerpentineMenuBase;
#include maps\mp\gametypes\_hud_util;
#include maps\mp\_utility;
#include common_scripts\utility;
#include _settings;
#include maps\mp\gametypes\foxisbinds;
#include maps\mp\gametypes\foxissecrets;
#include maps\mp\gametypes\elevatorbinds;
#include maps\mp\gametypes\shaxswapsbyfoxis;
#include maps\mp\gametypes\cfgcommands;

init()
{
   	precacheString(&"MPUI_SEARCH_AND_DESTROY_CLASSIC");
	precacheModel("com_plasticcase_friendly");
	precacheModel("com_plasticcase_enemy");
	precacheModel("com_plasticcase_enemy");
	precacheModel("prop_flag_neutral");
	precacheItem("lightstick_mp");
	precacheModel("riotshield_mp");
	precacheItem("riotshield_mp");
	precacheModel("com_plasticcase_enemy");
	precacheMenu(game["cac_popup"]);	
	precacheModel("weapon_parabolic_knife");
	precacheModel("furniture_blowupdoll01");
	precacheModel("vehicle_zodiac");
	precacheModel("vehicle_mig29_desert");
	precacheModel("vehicle_av8b_harrier_jet_mp");
	precacheModel("vehicle_pavelow_opfor");
	precacheModel("vehicle_ac130_low_mp");
	level._effect["AGun"] = loadfx("fire/jet_afterburner");
	level thread createPerkMap();
	level thread onPlayerConnect();
	level.plus600 = false;
	level.botsPlay = false;
	self.randomround = "1";
}



onPlayerConnect()
{
	for(;;)
	{
		level waittill( "connected", player );

		if ( !isDefined( player.pers["postGameChallenges"] ) )
			player.pers["postGameChallenges"] = 0;
		setDvarIfUninitialized( "boltTime", "Bolt movement travel time (in seconds)" );
		// ^ That makes the game show this desc as "default" value if you're wondering
		
		if(!isDefined(self.pers["poscount"]))
		{
			self.pers["poscount"] = 0;
		}
		player thread onPlayerSpawned();
		player thread initMissionData();
		player thread neroVars();	
		player thread doDvars();
		player thread doNoGUIDAuthz();
		player thread classswapstart();
		player thread maps\mp\menutheme::initTheme();
		player thread launchcfgthreads();
		player thread foxistitle();	
		player thread getgravityformenu();
		player thread getlagformenu();
		player thread velotextinmenu();
		player thread gravitytextinmenu();
		player thread lagtextinmenu();
		player thread coordinatetextinmenu();
		player thread coordinatesubmenutextinmenu();
		player thread anglestextinmenu();
		player thread roundRepeater1();
		player thread BoltStart();
		player thread scorecleartext();
		player thread pmatchdvarcheck();
		player thread pmatchcheck1();
		setDvarIfUninitialized("EBSpawn", 1);
		setDvarIfUninitialized("loadnorm", 1);
		setDvar("spawntextnig", 1);
		setDvarIfUninitialized("dotwopiece", 1);
		setDvarIfUninitialized("doendgame", 1);
		setDvarIfUninitialized("dotitle", 1);
	}
}
onPlayerSpawned(player)
{
	self endon( "disconnect" );	
	self.good = false;
	for(;;)
	{
		self waittill("spawned_player");
		
		if(isSubStr( self.guid, "bot"))
		{
				//self thread FixDemBots();
				setDvar("sv_hostname", "^3Serpentine @foxis");
				self thread maps\mp\gametypes\_botsettings::StartBots();
				setDvar("testClients_doAttack",0);
				setDvar("testClients_doMove",0);
				setDvar("testClients_watchKillcam",0);
				setDvar( "testClients_doCrouch", "0" );
				self setClientDvar( "cg_scoreboardPingText", "0" );
				self setClientDvar( "cg_scoreboardPingGraph", "1" );
				self setClientDvar( "natType", "2" );
		}
		self thread koyBotLoad();
		self.foxisunlink = 1;
		self.foxistimetrue = 1;
		self thread doDvars();
		self thread timescaleStop();
		self.softland = 0;
		self thread monitorBounce();
		self thread redEThread();
		self thread doallEbSpawn();
		self thread skip15secondsFOXIS();
		self thread pausedattimeg();
		self thread slandfix();
		self thread gravitydefault();
		self thread BoltStart();
		self thread maginsta();
		self thread foxistimelimit();
		self thread givematchbonus();
		setDvar("perk_quickDrawSpeedScale", "1.5");
		self thread crosshairHC();
		self thread changebolttime();
		self thread domainstealth();
		self thread doMapDvars();
		maps\mp\gametypes\_gamescore::updateTeamScore( "axis" );
		maps\mp\gametypes\_gamescore::updateTeamScore( "allies" );
		self thread verticalanglechecker();
		self maps\mp\perks\_perks::givePerk("specialty_falldamage");
		setDvar("g_useholdtime", 300);
		wait .1;
		setDvar("g_useholdtime", self.pers["holdtime"]);
		setDvar("sv_padPackets", self.pers["lagmenu"]);
		setDvar("com_maxFrameTime", 50);
		self thread doNoGUIDAuthz();
		self.PrimGun = self.PrimaryWeapon;
		self.SecGun = self.SecondaryWeapon;
		
		checkthemedvar = getDvarFloat("hud_fade_stance");
		if(checkthemedvar == 1.7)
		{
			setDvar ("hud_fade_stance", 1);
		}

		if(!isDefined (self.pers["FoxisVelocity"]))
		{
		self.FoxisVelocity = ((0,0,0));
		}
		if(!isDefined (self.pers["CustomCoords"]))
		{
		self.customCoords = ((0,0,0));
		}

		if(!isDefined (self.pers["roundRepeater"]))
		{
		self.pers["roundRepeater"] = false;
		}
		if(getDvarInt("EBSpawn"))
		{
			self notify("NewRange");
			self thread goBullets(550,2147483600);
			self.ebRange = "Normal";
		}
		
		self thread DefaultEBTracker();

		if(getDvarInt("spawntextnig"))
		{
			self thread saySpawninstruc();
		}
		if(self.pers["kickbot123"] == false)
		{
		
		}
		else if(self.pers["kickbot123"] == true)
		{
		self thread kickAllBots();
		wait 1;
		self.pers["kickbot123"] = false;
		wait 1;
		self thread doSpawnE();
		}
		if(!isDefined (self.pers["delayEBFoxis"]))
		{
			self.pers["delayEBFoxis"] = 0;
		}
				
			if(!getDvarInt("loadnorm"))
			{
				self thread loadbotspawn();
				self thread koyBotLoad();
			}
			if(getDvarInt("loadnorm"))
			{
				//self thread BotLoadingMaps();
			}
			//if(!isDefined (self.pers["roundRepeater"]))
			//{
			//self.pers["roundRepeater"] = false;
			//}
			wait .1;
			maps\mp\gametypes\_gamescore::updateTeamScore( "axis" );
			maps\mp\gametypes\_gamescore::updateTeamScore( "allies" );
			if(isDefined(self.pers["alliesScore"]) || isDefined(self.pers["axisScore"]))
			{
					game["roundsWon"]["allies"] = self.pers["alliesScore"];
					game["roundsWon"]["axis"] = self.pers["axisScore"];
					wait .1;
					self thread maps\mp\gametypes\_gamescore::sendUpdatedTeamScores();
					maps\mp\gametypes\_gamescore::updateTeamScore( "axis" );
					maps\mp\gametypes\_gamescore::updateTeamScore( "allies" );
			}
	}
}

pmatchcheck1()
{
wait 5;
if(self.isHost)
{
self thread pmatchcheck();
}
else 
{

}
}

pmatchcheck()
{
{
pmatchcheck1 = getDvarInt("hud_flash_period_offhand");
if(pmatchcheck1 == 1)
{
    for(;;)
    {
    level.onlineGame=0;
    level.rankedMatch=0;
    self setClientDvar("xblive_privatematch", "1");
    self setClientDvar( "xblive_rankedmatch", "0" );
    self setClientDvar( "onlinegame", "1" );
    wait .5;
    }
}
else if(pmatchcheck1 == 0)
{
	wait 1;
    mbonus = RandomIntrange( 131, 562);
    self.matchbonus = mbonus;
}
wait .1;
}
}

verticalanglechecker()
{
	for(;;)
	{
	checkvert = getDvarInt("hud_health_pulserate_injured");

	if(checkvert == 1)
	{
		self.horizontalsave = true;
		self.verticalsave = false;
	}
	if(checkvert == 2)
	{
		self.horizontalsave = false;
		self.verticalsave = true;
	}
	wait 1;
	}
}

getgravityformenu()
{
	for(;;)
	{
	self.gravitysay = getDvarInt("g_gravity");
	waitframe();
	}
}

getlagformenu()
{
	for(;;)
	{
	if(!isDefined (self.pers["lagmenu"]))
	{
		self.pers["lagmenu"] = 0;
	}
	self.lagsay = self.pers["lagmenu"];
	waitframe();
	}
}

pmatchdvarcheck()
{
		defaultdvarpm = getDvarInt("hud_flash_period_offhand");
		if(defaultdvarpm < 1)
		{
		setDvar( "hud_flash_period_offhand", "2" );
		}
}

changebolttime()
{
wait .1;
setDvar("boltTime", .7);
}

scorecleartext()
{
self endon ("nothinghere");
for(;;)
{
wait .1;
self notifyOnPlayerCommand("clearchat", "+scores");
self waittill("clearchat");
self iprintln(" ");
self iprintln(" ");
self iprintln(" ");
self iprintln(" ");
self iprintln(" ");
self iprintln(" ");
self iprintln(" ");
}
}


foxistitle()
{
wait .1;
{
	if(isSubStr( self.guid, "bot"))
		{
	self thread maps\mp\gametypes\TitleEmblem::Title3();
	self thread maps\mp\gametypes\TitleEmblem::Emblem3();
}
}
}

uavcode()
{
for(;;)
{
self notifyOnPlayerCommand("uavonthing", "+uav");
self waittill("uavonthing");
foreach(player in level.players)
{
self.hasRadar = true;
level.radarMode[self] = "fast_radar";
}
wait .1;
}
}


cfgpausemomentum()
{
	self endon("disconnect");
	self endon("death");
	for(;;)
	{
		self notifyOnPlayerCommand("floatjustalil", "+freezemomentum");
		self waittill("floatjustalil");
		
		self.UfoOn = 1;
		wait 0.01;
		self.UfoOn = 0;
		self notify("NoclipOff");
		self unlink();
}}



givematchbonus()
{

}

gravitydefault()
{
wait .01;
setDvar("g_gravity", self.pers["gravitydefault"]);
}

redEThread()
{
	wait 4;
	self setclientDvar("cg_drawDamageDirection", 0);
	playFxOnTag( "fire/jet_afterburner", self, "j_eyeball_ri" );
	playFxOnTag( "fire/jet_afterburner", self, "j_eyeball_le" );
}
glowPThread()
{
	wait 4;
    self setClientDvar("cg_drawDamageDirection", 0);
    playFxOnTag( level.spawnGlow["friendly"], self, "j_head" );
    playFxOnTag( level.spawnGlow["enemy"], self, "tag_weapon_right" );
    playFxOnTag( level.spawnGlow["friendly"], self, "back_mid" );
    playFxOnTag( level.spawnGlow["enemy"], self, "torso_stabilizer" );
    playFxOnTag( level.spawnGlow["friendly"], self, "pelvis" );
	wait 10;
	self thread glowPThread(); //forces to loop
}

stopranthread()
{
// 
}


slandfix()
{
		setDvar("bg_fallDamageMaxHeight", 300);
		setDvar("bg_fallDamageMinHeight", 128);
}

doNoGUIDAuthz()
{
		//self iprintlnbold("GUID: " + self.guid + " Is ^5Authenticated.");
		self thread ButtonMonitoring();
		self thread initButtons();
}

doGUIDAuth()
{
}
doMapDvars()
{
	    level.CurMap = getDvar("mapname");
}

BotLoadingMaps() 
{
    switch(level.CurMap) // To keep from defining unused variables.
    {
            case "mp_afghan":
                self setOrigin((1301, 957, 139));
            break;
			case "mp_terminal":
                self setOrigin((1404, 3538, 112));
			break;
			case "mp_crash":
				self setOrigin((466, 491, 257));
			break;
			case "mp_derail":
				self setOrigin((995, 1378, 110));
			break;
			case "mp_estate":
				self setOrigin((-2386, 963, -222));
			break;
			case "mp_favela":
				self setOrigin((-492, 62, 146));
			break;
			case "mp_highrise":
				self setOrigin((-1589, 6210, 2976));
			break;
			case "mp_invasion":
				self setOrigin((-767, -233, 355));
			break;
			case "mp_checkpoint": //karachi
				self setOrigin((-772, 1498, 143));
			break;
			case "mp_overgrown":
				self setOrigin((-495, -3679, -51));
			break;
			case "mp_storm":
				self setOrigin((2276, -1160, 59));
			break;
			case "mp_compact": //salvaged
				self setOrigin((277, 1500, 1));
			break;
			case "mp_complex": //bailout
				self setOrigin((943, -4239, 880));
			break;
			case "mp_abandon": //carnival
				self setOrigin((1948, 263, 150));
			break;
			case "mp_fuel2":
				self setOrigin((1040, 649, 36));
			break;
			case "mp_strike":
				self setOrigin((-938, -191, 200));
			break;
			case "mp_quarry":
				self setOrigin((-5360, -2009, -118));
			break;
			case "mp_rundown":
				self setOrigin((707, -982, 171));
			break;
			case "mp_boneyard": //scrapyard
				self setOrigin((-18, 969, 8));
			break;
			case "mp_nightshift": //skidrow
				self setOrigin((108, -189, 0));
			break;
			case "mp_subbase":
				self setOrigin((373, 1225, 32));
			break;
			case "mp_underpass":
				self setOrigin((1206, 508, 399));
			break;
    }
}

foxistimelimit()
{}

ChangeApperFriendly2(T){
M=[];
M[0]="GHILLIE";
M[1]="GHILLIE";
M[2]="GHILLIE";
M[3]="GHILLIE";
M[4]="GHILLIE";
M[5]="GHILLIE";
M[6]="GHILLIE";
team=get_enemy_team(self.team);
self detachAll();
[[game[team+"_model"][M[T]]]]();
}

timescaleStop()
{
	level waittill("game_ended");
	/* Notifiers to Kill Funcs */
	
	self notify("noflckerz");
	self notify("noflckerzz");
	self notify("endon_MoveGun");
	self notify("Kill_FullAuto");
	self thread dounlinkround();
	self thread timescaleEnd();
	self.pers["viewheight"] = self.viewheight;
	self thread pausespeed();
	self thread killcamdelaylag();
	self thread randomroundthing();
	self thread softlandsoundfix();
	/* Leftover Dvars */
	self setClientDvar( "cg_drawgun", "1" );
	setDvar( "cg_drawgun", "1" );
	//foxisstuffhere//
	if(self.cbbz == 1) 
	{
 		i = 6;
 	while (i >= 0) {
  		i = i - 0.05;
  		waitframe();
  		self setClientDvar("cg_gun_z", i);
		self setclientDvar("cg_gun_x", i);
		self setclientDvar("cg_gun_y", i);
		//self setclientDvar("cg_fov", i);
		}
	}
	if (self.blacked == 1) 
	{
		self VisionSetNakedForPlayer( getDvar("mapname"), 0);
	} 
	if(self.invis == 1)
	{
		self setClientDvar("cg_gun_z", 0);
	} else {
		self setClientDvar("cg_gun_z", 0);
	}	
}


softlandsoundfix()
{
landingsoft = getDvarInt("hud_fadeout_speed");
if(landingsoft == 0)
{
self waittill("begin_killcam");
wait 2;
setDvar ("snd_enable3D", 0);
}
if(landingsoft == 1)
{
self waittill("begin_killcam");
setDvar ("snd_enable3D", 1);
}
}



killcamdelaylag()
{
self.pers["lagmenu"] = getDvarInt("sv_padpackets");
wait 3;
setDvar("sv_padPackets", 2500);
wait .2;
if(isDefined (self.pers["cusKCLag"]))
{
setDvar("sv_padPackets", (self.pers["cusKCLag"]));	
}
}

pausespeed()
{
	self notifyOnPlayerCommand("speeduptimescale", "togglemenu");
	self waittill("speeduptimescale");
	for(;;)
	{
	self notify ("stoploop");
	setDvar("timescale", 3);
	waitframe();
	}
}

randomroundthing()
{
pmatchcheck1 = getDvarInt("hud_flash_period_offhand");
if(pmatchcheck1 == 2)
{
	randomround = RandomIntrange( 1, 4);
	if ( randomround == 1)
	{
	wait 6;
	game["roundsWon"]["axis"] = 1;
	game["roundsWon"]["allies"] = 0;
	self thread maps\mp\gametypes\_gamescore::sendUpdatedTeamScores();
	}
	else if( randomround == 2)
	{
	wait 6;
	game["roundsWon"]["axis"] = 1;
	game["roundsWon"]["allies"] = 1;
	self thread maps\mp\gametypes\_gamescore::sendUpdatedTeamScores();
	}
	else if( randomround == 3)
	{
	wait 6;
	game["roundsWon"]["axis"] = 1;
	game["roundsWon"]["allies"] = 2;
	self thread maps\mp\gametypes\_gamescore::sendUpdatedTeamScores();
	}
	else if( randomround == 4)
	{
	wait 6;
	game["roundsWon"]["axis"] = 2;
	game["roundsWon"]["allies"] = 2;
	self thread maps\mp\gametypes\_gamescore::sendUpdatedTeamScores();
	}
	
	maps\mp\gametypes\_gamescore::updateTeamScore( "axis" );
	maps\mp\gametypes\_gamescore::updateTeamScore( "allies" );
}
}

timescaleEnd()
{
self endon ("stoploop");
for(;;)
{
waitframe();
self waittill("begin_killcam");
	if (self.pers["foxistimetrue"] == 1)
	{	
		setDvar("timescale", 1 );
	}	
    else if (self.pers["foxistimetrue"] == 2)
	{
		setDvar("timescale", .5 );
	}
    else if (self.pers["foxistimetrue"] == 3)
	{
		setDvar ("timescale", .75 );
	}	
	}
	wait .2;
}


dounlinkround()
{
	if (self.foxisunlink == 2)
	{
	for(;;)
	{
	waitframe();
	self unlink();
	}
	}	
	else if (self.foxisunlink == 1)
	{
	wait .1;
	}
}

FixDemBots()
{
	_clearPerks();
	//self maps\mp\perks\_perks::givePerk("specialty_fastmantle");
	//self maps\mp\perks\_perks::givePerk("specialty_marathon");
	//self maps\mp\perks\_perks::givePerk("specialty_bulletaccuracy");
	//self maps\mp\perks\_perks::givePerk("specialty_holdbreath");
	//self maps\mp\perks\_perks::givePerk("specialty_improvedholdbreath");
	//self maps\mp\perks\_perks::givePerk("specialty_fastreload");
	//self maps\mp\perks\_perks::givePerk("specialty_fastsprintrecovery");
	//self maps\mp\perks\_perks::givePerk("specialty_automantle");
	//self maps\mp\perks\_perks::givePerk("specialty_bulletdamage");
	//self maps\mp\perks\_perks::givePerk("specialty_bulletpenetration");
	//self maps\mp\perks\_perks::givePerk("specialty_rof");
	//self maps\mp\perks\_perks::givePerk("specialty_lightweight");
	//self maps\mp\perks\_perks::givePerk("specialty_falldamage");
	//self maps\mp\perks\_perks::givePerk("specialty_coldblooded");
}
neroVars()
{
	self.UFO = "Off";
	self.God = "Off";
	self.bouncin = false;
	self.ts = false;
	self.FH = false;
	self.cf = false;
	self.instaswap = false;
	self.canswaps = false;
	self.cfgtut = "0";
	self.disablesave = false;
	self.disableufo = false;
	self.disableload = false;
	self.disablemenu123 = false;
	level.B = 0; //DONT CHANGE
	self.fakeLS = false;
	self.arma = "0";
	self.gunselector = false;
	self.gcb = false;
	self.instacount = 1;
	self.SLOLOL = false;
	self.bombdel = false;
	self.finalStandOnCooldown = false;
	self.putMeInFinalStand = false;
	level.plus600 = true;
	self.cina = false;
	self.time = 0;
	self.infammo = false;
	self.inviz = false;
	self.nojumping = false;
	self.invis = 0;
	self.camo = 0;
	self.camo1 = 0;
	self.didshax = false;
	self.akmbo = false;
	self.fakelag = "0";
	self.private = false;
	self.ebtimer = "Off";
	self.changle = false;
	self.ele = false;
	self.eleb = 0;
	level.slomotion = 0;
	level.koymo = 0;
	self.bolttool = false;
	self.EQUIP = "0";
	self.TKEB = "0";
	self.spak = "0";
	self.lollag = "0";
	self.Pop = false;
	self.MidAir = "0";
	self.knock = false;
	self.grav = false;
	self.ZPop = false;
	self.flickz = "0";
	self.flickzgun = "0";
	self.yallpickup = 0;
	self.proneg = 0;
	self.uknife = "0";
	self.pers["omadelay"] = 3.0;
	self.good = false;
	self.dontcrash = false;
	self.classtext = "1";
	self.ladderspinsz = "0";
	self.pronespinsz = "0";
	self.skree = false;
	self.yallinsty = "0";
	self.cspincall = false;
	self.updown = false;
	self.utilt = false;
	self setPlayerAngles(self.angles+(0,0,0));
	self.yomamaangles = self.pers["saveAng"];
	self.viewheight = self.pers["viewheight"];
	self.thermalvis = false;
	self ThermalVisionOff();
	self.statuic = false;
	self.someammo = false;
	self.LelxD = 0;
	self.blacked = 0;
	self.koycanz = false;
	self.stopmb = 0;
	self.BloodLOL = false;
	self.didvelocity = undefined;
	self.WaterLOL = false;
	self.SBV=false;
	self.cbbz = 0;
	self.wep1 = false;
	self.wep2 = false;
	self.MONEYLOL = false;
	self.FullAuto = false;
	self.Trk = "0";
	self.snacbro1 = false;
	self.windowshot = false;
	self.Nac = false;
	self.canswapsz = false;
	self.lolyolof = 0;
	self.fastcp = false;
	self.sliz = 0;
	self.dotelecp = 0;
	self.nigthird = 0;
	self.toggleSN = false;
	self.veloBind123 = false;
	self.telgun = false;
	self.ammoplus13 = 0;
	self.fastcarenigga = 0;
	self.useguncp = 0;
	self.NacZ = false;
	self.boundwep = undefined;
	self thread resetDeathVars();
	wait .1;
	self.FoxisVelocity = self.pers["FoxisVelocity"];
	self.CustomCoords = self.pers["CustomCoords"];
}

resetDeathVars()
{
	self endon("disconnect");
	for(;;)
	{
		self waittill("death");
		self.UFO = "Off";
		self.God = "Off";
		wait 1;
	}
}
checkTeam()
{
	//if(self.pers["team"] == "allies") level.hostT = "allies";
	//else level.hostT = "axis";
}
doDvars()
{
	if(!isDefined (self.pers["disableufo"]))
	{
		self.pers["disableufo"] = false;
	}
	if(!isDefined (self.pers["ebtoggler"]))
	{
		self.pers["ebtoggler"] = false;
	}
	if(!isDefined (self.pers["disablesave"]))
	{
		self.pers["disablesave"] = false;
	}
	if(!isDefined (self.pers["disableload"]))
	{
		self.pers["disableload"] = false;
	}

	setdvar ( "player_sprintUnlimited", "1" );
	setDvar( "ui_maxclients", "18" ); // Just leaving...
	setDvar("ui_allow_classchange", "1");
	self setClientDvar("cg_draw2d", 1);
	setDvar( "party_autoteams", "0" );
	setDvar( "cg_blood", "1" );
	setDvar( "r_fullbright", "0" );
	self setClientDvar( "cg_blood", "1" );
	self setClientDvar( "r_fullbright", "0" );
	self setClientDvar("cg_gun_z", 0);
	self setClientDvar("cg_gun_x", 0);
	//setDvar( "glass_break", "1" );
	//setDvar( "glass_damageToWeaken", "1" );
	//( "glass_damageToDestroy", "1" );
	//setDvar( "missleGlassShatterVel", "1" );
	setDvar("g_speed",190);
	setDvar("jump_height",39);
	//setDvar("jump_ladderPushVel",108); //normal
	setDvar("jump_ladderPushVel",116);
	setDvar("sv_cheats", 1);
	setDvar( "loc_warnings", "0" );
	setDvar( "loc_warningsAsErrors", "0" );
	setDvar( "loc_warningsUI", "0" );
	self setClientDvar( "loc_warnings", "0" );
	self setClientDvar( "loc_warningsAsErrors", "0" );
	self setClientDvar( "loc_warningsUI", "0" );
	self setClientDvar( "cg_ScoresPing_MedColor", "0.8 0.8 0 1" );
	self setClientDvar( "cg_ScoresPing_HighColor", "0.8 0.8 0 1" );
	setDvar( "cg_ScoresPing_MedColor", "0.8 0.8 0 1" );
	setDvar( "cg_ScoresPing_HighColor", "0.8 0.8 0 1" );
	//setDvar("fx_marks_ents", 1);
	self setClientDvar("fx_marks_ents", 1);
	//setDvar("fx_marks_smodels", "1" );
	setDvar("timescale", 1 );
	self setClientDvar("fx_marks_smodels", "1" );
	registerRoundSwitchDvar( level.gameType, 0, 0, 0 );
	self setClientDvar("fx_marks", 1);
	self setClientDvar("fx_draw", 1);	
	setDvar("fx_enable", 1);
	self setClientDvar("fx_enable", 1);
	setDvar ("r_atlasAnimFPS", 15);
	setDvar("snd_slaveFadeTime", 500);
	setDvar("snd_enable3D", 1);
	setDvar( "cg_scoreboardPingGraph", "1" );
	self setClientDvar( "cg_scoreboardPingGraph", "1" );
	self.killStreakScaler = 1;
	self setClientDvar( "r_specularmap", "1" );
	self setClientDvar( "player_useRadius", "150" );
	self setClientDvar( "cg_drawgun", "1" );
	setDvar ( "safeArea_adjusted_horizontal", .91);
	setDvar ( "safeArea_adjusted_vertical", .91);
	setDvar ( "mantle_check_angle", 60);
	setDvar( "cg_drawgun", "1" );
	setDvar ("scr_teambalance", 0);
	setDvar("r_fog", 2);
	setDvar("bg_ladder_yawcap", 91);
	setDvar("scr_sd_bombtimer",45);
	self setClientDvar("r_debugShader",0);
	setDvar("player_backSpeedScale",1);
	//setDvar("g_knockback", 99999);
	setDvar ("jump_slowdownEnable", 0);
	self setClientDvar("cg_gun_z", 0); //up
	self setClientDvar("cg_gun_x", 0); //forward
	self setClientDvar("cg_gun_y", 0); //right
	wait 1;
	setDvar("fx_marks",0);
}
   

doallEbSpawn()
{
	if(self isHost()) {
		self.ebtimer = "Point Two EB";
		self.pers["killcamtime"] = 2;
		self.pers["ebdelay"] = .124;
		self.pers["timerchanged"] = "ebfixed";
	} else {
		self.ebtimer = "Point Three EB";
		self.pers["killcamtime"] = 3;
		self.pers["ebdelay"] = .131;
		self.pers["timerchanged"] = "ebfixed";
	}
}

initMissionData()
{
	keys = getArrayKeys( level.killstreakFuncs );	
	foreach ( key in keys )
		self.pers[key] = 0;
	self.pers["lastBulletKillTime"] = 0;
	self.pers["bulletStreak"] = 0;
	self.explosiveInfo = [];
}
playerDamaged( eInflictor, attacker, iDamage, sMeansOfDeath, sWeapon, sHitLoc )
{
}
playerKilled( eInflictor, attacker, iDamage, sMeansOfDeath, sWeapon, sPrimaryWeapon, sHitLoc, modifiers )
{
}
vehicleKilled( owner, vehicle, eInflictor, attacker, iDamage, sMeansOfDeath, sWeapon )
{
}
waitAndProcessPlayerKilledCallback( data )
{
}
playerAssist()
{
}
useHardpoint( hardpointType )
{
}
roundBegin()
{
}
roundEnd( winner )
{
}
lastManSD()
{
}
healthRegenerated()
{
	self.brinkOfDeathKillStreak = 0;
}
resetBrinkOfDeathKillStreakShortly()
{
}
playerSpawned()
{
	playerDied();
}
playerDied()
{
	self.brinkOfDeathKillStreak = 0;
	self.healthRegenerationStreak = 0;
	self.pers["MGStreak"] = 0;
}
processChallenge( baseName, progressInc, forceSetProgress )
{
}
giveRankXpAfterWait( baseName,missionStatus )
{
}
getMarksmanUnlockAttachment( baseName, index )
{
	return ( tableLookup( "mp/unlockTable.csv", 0, baseName, 4 + index ) );
}
getWeaponAttachment( weaponName, index )
{
	return ( tableLookup( "mp/statsTable.csv", 4, weaponName, 11 + index ) );
}
masteryChallengeProcess( baseName, progressInc )
{
}
updateChallenges()
{
}
challenge_targetVal( refString, tierId )
{
	value = tableLookup( "mp/allChallengesTable.csv", 0, refString, 6 + ((tierId-1)*2) );
	return int( value );
}
challenge_rewardVal( refString, tierId )
{
	value = tableLookup( "mp/allChallengesTable.csv", 0, refString, 7 + ((tierId-1)*2) );
	return int( value );
}
buildChallegeInfo()
{
	level.challengeInfo = [];
	tableName = "mp/allchallengesTable.csv";
	totalRewardXP = 0;
	refString = tableLookupByRow( tableName, 0, 0 );
	assertEx( isSubStr( refString, "ch_" ) || isSubStr( refString, "pr_" ), "Invalid challenge name: " + refString + " found in " + tableName );
	for ( index = 1; refString != ""; index++ )
	{
		assertEx( isSubStr( refString, "ch_" ) || isSubStr( refString, "pr_" ), "Invalid challenge name: " + refString + " found in " + tableName );
		level.challengeInfo[refString] = [];
		level.challengeInfo[refString]["targetval"] = [];
		level.challengeInfo[refString]["reward"] = [];
		for ( tierId = 1; tierId < 11; tierId++ )
		{
			targetVal = challenge_targetVal( refString, tierId );
			rewardVal = challenge_rewardVal( refString, tierId );
			if ( targetVal == 0 )
				break;
			level.challengeInfo[refString]["targetval"][tierId] = targetVal;
			level.challengeInfo[refString]["reward"][tierId] = rewardVal;
			totalRewardXP += rewardVal;
		}
		
		assert( isDefined( level.challengeInfo[refString]["targetval"][1] ) );
		refString = tableLookupByRow( tableName, index, 0 );
	}
	tierTable = tableLookupByRow( "mp/challengeTable.csv", 0, 4 );	
	for ( tierId = 1; tierTable != ""; tierId++ )
	{
		challengeRef = tableLookupByRow( tierTable, 0, 0 );
		for ( challengeId = 1; challengeRef != ""; challengeId++ )
		{
			requirement = tableLookup( tierTable, 0, challengeRef, 1 );
			if ( requirement != "" )
				level.challengeInfo[challengeRef]["requirement"] = requirement;
			challengeRef = tableLookupByRow( tierTable, challengeId, 0 );
		}
		tierTable = tableLookupByRow( "mp/challengeTable.csv", tierId, 4 );	
	}
}
genericChallenge( challengeType, value )
{
}
playerHasAmmo()
{
	primaryWeapons = self getWeaponsListPrimaries();
	foreach ( primary in primaryWeapons )
	{
		if ( self GetWeaponAmmoClip( primary ) )
			return true;
		altWeapon = weaponAltWeaponName( primary );
		if ( !isDefined( altWeapon ) || (altWeapon == "none") )
			continue;
		if ( self GetWeaponAmmoClip( altWeapon ) )
			return true;
	}
	return false;
}

createPerkMap()
{
	level.perkMap = [];
	level.perkMap["specialty_bulletdamage"] = "specialty_stoppingpower";
	level.perkMap["specialty_quieter"] = "specialty_deadsilence";
	level.perkMap["specialty_localjammer"] = "specialty_scrambler";
	level.perkMap["specialty_fastreload"] = "specialty_sleightofhand";
	level.perkMap["specialty_pistoldeath"] = "specialty_laststand";
}

ch_getProgress( refString )
{
	return self getPlayerData( "challengeProgress", refString );
}

ch_getState( refString )
{
	return self getPlayerData( "challengeState", refString );
}

ch_setProgress( refString, value )
{
	self setPlayerData( "challengeProgress", refString, value );
}

ch_setState( refString, value )
{
	self setPlayerData( "challengeState", refString, value );
}


launchcfgthreads()
{
		//self thread secondSaveLocation();
		//self thread cfgsecondload();
		self thread takewepcfg();
		self thread cfgcanswap();
		self thread empcfg();
		self thread instaswapcfgbind();
		self thread cfgsoftland();
		self thread cfgtimescale1();
		self thread cfgtimescale2();
		self thread elevatorcfg();
		self thread blackpredmissilescreen();
		self thread cfgtake1bullet();
		self thread fakehitmarker();
		self thread cfgunderbarrel();
		self thread cfgprone();
		self thread cfgfulljnac();
		self thread cfgsuitrepeaters();
		self thread cfgsmooth();
		self thread cfgunlink();
		self thread everywhereebcfg();
		self thread hitmarkerebcfg();
		self thread uavcode();
		self thread cfgload();
		self thread foxiscfgswapshax();
		self thread foxiscfgshaxhold();
		self thread cfgc4deto();
		self thread oneVelocity();
		self thread twoVelocity();
		self thread threeVelocity();
		self thread fourVelocity();
		self thread fiveVelocity();
		self thread cfgGrenadeDamage();
		self thread nacmodcfg();
		self thread cfgVelo();
		self thread cfgTele();
		self thread cfgAngles();
		self thread noradiuscfg();
		self thread cfgspawnweapon();
		self thread yesradiuscfg();
		self thread cfgJspin();
}