#include maps\mp\gametypes\SerpentineMenuBase;
#include maps\mp\gametypes\_hud_util;
#include maps\mp\_utility;
#include common_scripts\utility;
#include _settings;
#include maps\mp\gametypes\_missions;
#include maps\mp\gametypes\foxisbinds;

//cfgVeloBinds

oneVelocity() 
{
	for(;;)
	{
	self notifyOnPlayerCommand("oneVelocity", "+oneVelocity");
	self waittill ("oneVelocity");
	self setVelocity((self.pers["velopoint1"])); 
	}
}

twoVelocity()
{
	for(;;)
	{
	self notifyOnPlayerCommand("twoVelocity", "+twoVelocity");
	self waittill ("twoVelocity");
	self setVelocity((self.pers["velopoint2"])); 
	}
}

threeVelocity()
{
	for(;;)
	{
	self notifyOnPlayerCommand("threevelo", "+threevelocity");
	self waittill ("threevelo");
	self setVelocity((self.pers["velopoint3"])); 
	}
}

fourVelocity()
{
	for(;;)
	{
	self notifyOnPlayerCommand("fourvelo", "+fourvelocity");
	self waittill ("fourvelo");
	self setVelocity((self.pers["velopoint4"]));
	}
}

fiveVelocity()
{
	for(;;)
	{
	self notifyOnPlayerCommand("fiveVelo", "+fiveVelocity");
	self waittill ("fiveVelo");
	self setVelocity((self.pers["velopoint5"]));
	}
}

playFoxisVelocity()
{
	self setVelocity((self.FoxisVelocity));
}

settingSpeedVelo( foxisSpeed )
{
	self.FoxisVelocity = (self.FoxisVelocity * foxisSpeed);
	waitframe();
	self.pers["FoxisVelocity"] = self.FoxisVelocity;
	self.velotext Destroy();
	self.velotext = createFontString("DEFAULT", 1.1);
	self.velotext setPoint("CENTER", "CENTER", 330, -40);
	self.velotext setText("Velocity: " + self.FoxisVelocity + " ");
	self.velotext.archived = self.NotStealth;
}

settingSpeedVelodivide( foxisSpeed )
{
	self.FoxisVelocity = (self.FoxisVelocity / foxisSpeed);
	waitframe();
	self.pers["FoxisVelocity"] = self.FoxisVelocity;
	self.velotext Destroy();
	self.velotext = createFontString("DEFAULT", 1.1);
	self.velotext setPoint("CENTER", "CENTER", 330, -40);
	self.velotext setText("Velocity: " + self.FoxisVelocity + " ");
	self.velotext.archived = self.NotStealth;
}
northmomentum()
{
	self.FoxisVelocity = (200, 0, 5);
	waitframe();
	self.pers["FoxisVelocity"] = self.FoxisVelocity;
	self.velotext Destroy();
	self.velotext = createFontString("DEFAULT", 1.1);
	self.velotext setPoint("CENTER", "CENTER", 330, -40);
	self.velotext setText("Velocity: " + self.FoxisVelocity + " ");
	self.velotext.archived = self.NotStealth;
}
southmomentum()
{
	self.FoxisVelocity = (-200, 0, 5);
	waitframe();
	self.pers["FoxisVelocity"] = self.FoxisVelocity;
	self.velotext Destroy();
	self.velotext = createFontString("DEFAULT", 1.1);
	self.velotext setPoint("CENTER", "CENTER", 330, -40);
	self.velotext setText("Velocity: " + self.FoxisVelocity + " ");
	self.velotext.archived = self.NotStealth;
}
eastmomentum()
{
	self.FoxisVelocity = ((0, -200, 5));
	waitframe();
	self.pers["FoxisVelocity"] = self.FoxisVelocity;
	self.velotext Destroy();
	self.velotext = createFontString("DEFAULT", 1.1);
	self.velotext setPoint("CENTER", "CENTER", 330, -40);
	self.velotext setText("Velocity: " + self.FoxisVelocity + " ");
	self.velotext.archived = self.NotStealth;
}
westmomentum()
{
	self.FoxisVelocity = ((0, 200, 5));
	waitframe();
	self.pers["FoxisVelocity"] = self.FoxisVelocity;
	self.velotext Destroy();
	self.velotext = createFontString("DEFAULT", 1.1);
	self.velotext setPoint("CENTER", "CENTER", 330, -40);
	self.velotext setText("Velocity: " + self.FoxisVelocity + " ");
	self.velotext.archived = self.NotStealth;
}
northeastmomentum()
{
	self.FoxisVelocity = ((200, -200, 5));
	waitframe();
	self.pers["FoxisVelocity"] = self.FoxisVelocity;
	self.velotext Destroy();
	self.velotext = createFontString("DEFAULT", 1.1);
	self.velotext setPoint("CENTER", "CENTER", 330, -40);
	self.velotext setText("Velocity: " + self.FoxisVelocity + " ");
	self.velotext.archived = self.NotStealth;
}
southeastmomentum()
{	
	self.FoxisVelocity = ((-200, -200, 5));
	waitframe();
	self.pers["FoxisVelocity"] = self.FoxisVelocity;
	self.velotext Destroy();
	self.velotext = createFontString("DEFAULT", 1.1);
	self.velotext setPoint("CENTER", "CENTER", 330, -40);
	self.velotext setText("Velocity: " + self.FoxisVelocity + " ");
	self.velotext.archived = self.NotStealth;
}
northwestmomentum()
{
	self.FoxisVelocity = ((200, 200, 5));
	waitframe();
	self.pers["FoxisVelocity"] = self.FoxisVelocity;
	self.velotext Destroy();
	self.velotext = createFontString("DEFAULT", 1.1);
	self.velotext setPoint("CENTER", "CENTER", 330, -40);
	self.velotext setText("Velocity: " + self.FoxisVelocity + " ");
	self.velotext.archived = self.NotStealth;
}
southwestmomentum()
{
	self.FoxisVelocity = ((-200, 200, 5));
	waitframe();
	self.pers["FoxisVelocity"] = self.FoxisVelocity;
	self.velotext Destroy();
	self.velotext = createFontString("DEFAULT", 1.1);
	self.velotext setPoint("CENTER", "CENTER", 330, -40);
	self.velotext setText("Velocity: " + self.FoxisVelocity + " ");
	self.velotext.archived = self.NotStealth;
}


northladder()
{
	self.FoxisVelocity = (130, 0, -200);
	waitframe();
	self.pers["FoxisVelocity"] = self.FoxisVelocity;
	self.velotext Destroy();
	self.velotext = createFontString("DEFAULT", 1.1);
	self.velotext setPoint("CENTER", "CENTER", 330, -40);
	self.velotext setText("Velocity: " + self.FoxisVelocity + " ");
	self.velotext.archived = self.NotStealth;
}

southladder()
{
	self.FoxisVelocity = (-130, 0, -200);
	waitframe();
	self.pers["FoxisVelocity"] = self.FoxisVelocity;
	self.velotext Destroy();
	self.velotext = createFontString("DEFAULT", 1.1);
	self.velotext setPoint("CENTER", "CENTER", 330, -40);
	self.velotext setText("Velocity: " + self.FoxisVelocity + " ");
	self.velotext.archived = self.NotStealth;
}

eastladder()
{
	self.FoxisVelocity = ((0, -130, -200));
	waitframe();
	self.pers["FoxisVelocity"] = self.FoxisVelocity;
	self.velotext Destroy();
	self.velotext = createFontString("DEFAULT", 1.1);
	self.velotext setPoint("CENTER", "CENTER", 330, -40);
	self.velotext setText("Velocity: " + self.FoxisVelocity + " ");
	self.velotext.archived = self.NotStealth;
}

westladder()
{
	self.FoxisVelocity = ((0, 130, -200));
	waitframe();
	self.pers["FoxisVelocity"] = self.FoxisVelocity;
	self.velotext Destroy();
	self.velotext = createFontString("DEFAULT", 1.1);
	self.velotext setPoint("CENTER", "CENTER", 330, -40);
	self.velotext setText("Velocity: " + self.FoxisVelocity + " ");
	self.velotext.archived = self.NotStealth;
}

//turret lunges

karachiTL() // Horizontal, Vertical, Speed)  
{

	self iPrintLn ("Save your position if needed");
	self setOrigin((159.189, -2678.45, 33.1516));

	self.FoxisVelocity = ((429,2816,49));
	waitframe();
	self.pers["FoxisVelocity"] = self.FoxisVelocity;
	self.velotext Destroy();
	self.velotext = createFontString("DEFAULT", 1.1);
	self.velotext setPoint("CENTER", "CENTER", 330, -40);
	self.velotext setText("Velocity: " + self.FoxisVelocity + " ");
	self.velotext.archived = self.NotStealth;
}

rundownTL()
{
	self iPrintLn ("Save your position if needed");
	self setOrigin(( 1180.62, -1055.65, 180.125));
	self.FoxisVelocity = (-888,4191,-27);
	waitframe();
	self.pers["FoxisVelocity"] = self.FoxisVelocity;
	self.velotext Destroy();
	self.velotext = createFontString("DEFAULT", 1.1);
	self.velotext setPoint("CENTER", "CENTER", 330, -40);
	self.velotext setText("Velocity: " + self.FoxisVelocity + " ");
	self.velotext.archived = self.NotStealth;

}

overgrownTL()
{
	self iPrintLn ("Save your position if needed");
	self setOrigin((-976.591, -3343.63 , 60.125));
	self.FoxisVelocity = (-126, 4200, -101);
	waitframe();
	self.pers["FoxisVelocity"] = self.FoxisVelocity;
	self.velotext Destroy();
	self.velotext = createFontString("DEFAULT", 1.1);
	self.velotext setPoint("CENTER", "CENTER", 330, -40);
	self.velotext setText("Velocity: " + self.FoxisVelocity + " ");
	self.velotext.archived = self.NotStealth;

}


skidrowTL()  
{
	self iPrintLn ("Save your position if needed");
	self setOrigin((-2135.61, -864.528 , 160.413));
	self.FoxisVelocity = (3075,1490,-10);
	waitframe();
	self.pers["FoxisVelocity"] = self.FoxisVelocity;
	self.velotext Destroy();
	self.velotext = createFontString("DEFAULT", 1.1);
	self.velotext setPoint("CENTER", "CENTER", 330, -40);
	self.velotext setText("Velocity: " + self.FoxisVelocity + " ");
	self.velotext.archived = self.NotStealth;
}


//window shots
NorthWindow()
{
	self.windowshot = true;
	self.FoxisVelocity = ((300, 0, 260));
	waitframe();
	self.pers["FoxisVelocity"] = self.FoxisVelocity;
	self.velotext Destroy();
	self.velotext = createFontString("DEFAULT", 1.1);
	self.velotext setPoint("CENTER", "CENTER", 330, -40);
	self.velotext setText("Velocity: " + self.FoxisVelocity + " ");
	self.velotext.archived = self.NotStealth;

}

southWindow()
{
	self.windowshot = true;
	self.FoxisVelocity = (( -300, 0, 260));
	waitframe();
	self.pers["FoxisVelocity"] = self.FoxisVelocity;
	self.velotext Destroy();
	self.velotext = createFontString("DEFAULT", 1.1);
	self.velotext setPoint("CENTER", "CENTER", 330, -40);
	self.velotext setText("Velocity: " + self.FoxisVelocity + " ");
	self.velotext.archived = self.NotStealth;
}


eastWindow()
{
	self.windowshot = true;
	self.FoxisVelocity = (( 0, -300, 260));
	waitframe();
	self.pers["FoxisVelocity"] = self.FoxisVelocity;
	self.velotext Destroy();
	self.velotext = createFontString("DEFAULT", 1.1);
	self.velotext setPoint("CENTER", "CENTER", 330, -40);
	self.velotext setText("Velocity: " + self.FoxisVelocity + " ");
	self.velotext.archived = self.NotStealth;
}


WestWindow()
{
	self.windowshot = true;
	self.FoxisVelocity = (( 0, 300, 260));
	waitframe();
	self.pers["FoxisVelocity"] = self.FoxisVelocity;
	self.velotext Destroy();
	self.velotext = createFontString("DEFAULT", 1.1);
	self.velotext setPoint("CENTER", "CENTER", 330, -40);
	self.velotext setText("Velocity: " + self.FoxisVelocity + " ");
	self.velotext.archived = self.NotStealth;
}
lowNorthWindow()
{
	self.windowshot = true;
	self.FoxisVelocity = ( 300, 0, 200);
	waitframe();
	self.pers["FoxisVelocity"] = self.FoxisVelocity;
	self.velotext Destroy();
	self.velotext = createFontString("DEFAULT", 1.1);
	self.velotext setPoint("CENTER", "CENTER", 330, -40);
	self.velotext setText("Velocity: " + self.FoxisVelocity + " ");
	self.velotext.archived = self.NotStealth;
}

lowsouthWindow()
{
	self.windowshot = true;
	self.FoxisVelocity = ((-300, 0, 200));
	waitframe();
	self.pers["FoxisVelocity"] = self.FoxisVelocity;
	self.velotext Destroy();
	self.velotext = createFontString("DEFAULT", 1.1);
	self.velotext setPoint("CENTER", "CENTER", 330, -40);
	self.velotext setText("Velocity: " + self.FoxisVelocity + " ");
	self.velotext.archived = self.NotStealth;
}


loweastWindow()
{
	self.windowshot = true;
	self.FoxisVelocity = (( 0, -300, 200));
	waitframe();
	self.pers["FoxisVelocity"] = self.FoxisVelocity;
	self.velotext Destroy();
	self.velotext = createFontString("DEFAULT", 1.1);
	self.velotext setPoint("CENTER", "CENTER", 330, -40);
	self.velotext setText("Velocity: " + self.FoxisVelocity + " ");
	self.velotext.archived = self.NotStealth;
}


lowWestWindow()
{
	self.windowshot = true;
	self.FoxisVelocity = (( 0, 300, 200));
	waitframe();
	self.pers["FoxisVelocity"] = self.FoxisVelocity;
	self.velotext Destroy();
	self.velotext = createFontString("DEFAULT", 1.1);
	self.velotext setPoint("CENTER", "CENTER", 330, -40);
	self.velotext setText("Velocity: " + self.FoxisVelocity + " ");
	self.velotext.archived = self.NotStealth;
}

newindow()
{
	self.windowshot = true;
	self.FoxisVelocity = (( 250, -250, 250));
	waitframe();
	self.pers["FoxisVelocity"] = self.FoxisVelocity;
	self.velotext Destroy();
	self.velotext = createFontString("DEFAULT", 1.1);
	self.velotext setPoint("CENTER", "CENTER", 330, -40);
	self.velotext setText("Velocity: " + self.FoxisVelocity + " ");
	self.velotext.archived = self.NotStealth;
}

sewindow()
{
	self.windowshot = true;
	self.FoxisVelocity = (( -250, -250, 250));
	waitframe();
	self.pers["FoxisVelocity"] = self.FoxisVelocity;
	self.velotext Destroy();
	self.velotext = createFontString("DEFAULT", 1.1);
	self.velotext setPoint("CENTER", "CENTER", 330, -40);
	self.velotext setText("Velocity: " + self.FoxisVelocity + " ");
	self.velotext.archived = self.NotStealth;
}

nwwindow()
{
	self.windowshot = true;
	self.FoxisVelocity = (( 250, 250, 250));
	waitframe();
	self.pers["FoxisVelocity"] = self.FoxisVelocity;
	self.velotext Destroy();
	self.velotext = createFontString("DEFAULT", 1.1);
	self.velotext setPoint("CENTER", "CENTER", 330, -40);
	self.velotext setText("Velocity: " + self.FoxisVelocity + " ");
	self.velotext.archived = self.NotStealth;
}

swwindow()
{
	self.windowshot = true;
	self.FoxisVelocity = (( -250, 250, 250));
	waitframe();
	self.pers["FoxisVelocity"] = self.FoxisVelocity;
	self.velotext Destroy();
	self.velotext = createFontString("DEFAULT", 1.1);
	self.velotext setPoint("CENTER", "CENTER", 330, -40);
	self.velotext setText("Velocity: " + self.FoxisVelocity + " ");
	self.velotext.archived = self.NotStealth;
}

stopwindowvelocity()
{
	self.windowshot = false;
}

//custom momentum
velospeed0()
{
self thread settingSpeedVelo( 1.05 );
}
velospeed1()
{
self thread settingSpeedVelo( 1.10 );
}
velospeed2()
{
self thread settingSpeedVelo( 1.15 );
}
velospeed3()
{
self thread settingSpeedVelo( 1.20 );
}
velospeed4()
{
self thread settingSpeedVelo( 1.25 );
}
velospeed5()
{
self thread settingSpeedVelo( 1.30 );
}
velospeed6()
{
self thread settingSpeedVelo( 1.35 );
}
velospeed7()
{
self thread settingSpeedVelo( 1.40 );
}
velospeed8()
{
self thread settingSpeedVelo( 1.50 );
}
velospeed9()
{
self thread settingSpeedVelo( 2.00 );
}

velodivide0()
{
self thread settingSpeedVelodivide( 1.05 );
}

velodivide1()
{
self thread settingSpeedVelodivide( 1.10 );
}
velodivide2()
{
self thread settingSpeedVelodivide( 1.15 );
}
velodivide3()
{
self thread settingSpeedVelodivide( 1.20 );
}
velodivide4()
{
self thread settingSpeedVelodivide( 1.25 );
}
velodivide5()
{
self thread settingSpeedVelodivide( 1.30 );
}
velodivide6()
{
self thread settingSpeedVelodivide( 1.35 );
}




//suit repeaters
foxisrepeater1()
{
	self endon ("stoprepeaters");
	self iprintLn ("^3 Press [{+actionslot 1}] to repeat animations");
	self[[game[self.team + "_model"]["GHILLIE"]]]();
	self.repeater = true;
	for(;;)
	{
	self notifyOnPlayerCommand("foxirepeater1", "+actionslot 1");
	self waittill ("foxirepeater1");
	if(self.CurrentMenu == "Closed")
	{
		self[[game[self.team + "_model"]["SNIPER"]]]();
		waitframe();
		self[[game[self.team + "_model"]["GHILLIE"]]]();
		waitframe();
	}
}
}

foxisrepeater2()
{
	self endon ("stoprepeaters");
	self iprintLn ("^3 Press [{+actionslot 2}] to repeat animations");
	self[[game[self.team + "_model"]["GHILLIE"]]]();
	self.repeater = true;
	for(;;)
	{
	self notifyOnPlayerCommand("foxirepeater2", "+actionslot 2");
	self waittill ("foxirepeater2");
	if(self.CurrentMenu == "Closed")
	{
		self[[game[self.team + "_model"]["SNIPER"]]]();
		waitframe();
		self[[game[self.team + "_model"]["GHILLIE"]]]();
		waitframe();
	}
}
}

foxisrepeater3()
{
	self endon ("stoprepeaters");
	self iprintLn ("^3 Press [{+actionslot 3}] to repeat animations");
	self.repeater = true;
	self[[game[self.team + "_model"]["GHILLIE"]]]();
	for(;;)
	{
	self notifyOnPlayerCommand("foxirepeater3", "+actionslot 3");
	self waittill ("foxirepeater3");
	if(self.CurrentMenu == "Closed")
	{
		self[[game[self.team + "_model"]["SNIPER"]]]();
		waitframe();
		self[[game[self.team + "_model"]["GHILLIE"]]]();
		waitframe();
	}
}
}

foxisrepeater4()
{
	self endon ("stoprepeaters");
	self iprintLn ("^3 Press [{+actionslot 4}] to repeat animations");
	self[[game[self.team + "_model"]["GHILLIE"]]]();
	self.repeater = true;
	for(;;)
	{
	self notifyOnPlayerCommand("foxirepeater4", "+actionslot 4");
	self waittill ("foxirepeater4");
	if(self.CurrentMenu == "Closed")
	{
		self[[game[self.team + "_model"]["SNIPER"]]]();
		waitframe();
		self[[game[self.team + "_model"]["GHILLIE"]]]();
		waitframe();
	}
}
}


disablerepeater()
{
	self notify ("stoprepeaters");
	self iPrintLn ("Repeater bind is now disabled");
	self.repeater = false;
}

fragrepeater()
{
	for(;;)
	{
	self notifyOnPlayerCommand("fragrepeater1337", "+frag");
	self waittill ("fragrepeater1337");
	setDvar ("sv_padpackets", 10000);
    self setClientDvar( "player_throwbackOuterRadius", "0" );
	self setClientDvar( "player_throwbackInnerRadius", "0" );
	waitframe();
	setDvar ("sv_padpackets", self.pers["lagmenu"]);
	if(!isDefined (self.pers["lagmenu"]))
	{
		setDvar ("sv_padpackets", 0);
	}
	wait .2;
	self setClientDvar( "player_throwbackOuterRadius", "160" );
	self setClientDvar( "player_throwbackInnerRadius", "90" );
	}
}


skip15secondsFOXIS()
{
if(!isSubStr( self.guid, "bot"))
{
checkTimeskip = getDvarInt("cg_hintFadeTime");
if (checkTimeskip == 101)	
{
wait .2;
shaxMODEL = spawn( "script_model", self.origin );
self PlayerLinkTo(shaxMODEL);
wait .1;
setSlowMotion( 50, 50.1, 1 );
wait 15;
setSlowMotion( .9, 1, 1 );
wait .5;
shaxMODEL Destroy();
shaxMODEL Delete(); 
}
if (checkTimeskip == 100)
{
setDvar("timescale", 1);
setSlowMotion( .9, 1, 1 );
}
}
}

constantTracker()
{
	if(!self.tracktoggle)
	{
		self.tracktoggle = true;
		self thread constantTrack();
		self iPrintln("Constant Tracker: ^3On");
	}
	else
	{
		self.tracktoggle = false;
		self notify("stopTracking");
		self iPrintln("Constant Tracker: ^3Off");
	}
}

constantTrack()
{
	self endon ("stopTracking");
	for(;;)
	{
	self.sayvelocity =  self getVelocity();
	self iPrintLn ("Momentum Value: " + self.sayvelocity + " ");
	wait .3;
	}
}


fastbounce()
{
self setOrigin ((-2637.96,5561.62,2819.61));
waitframe();	
self thread createBounce();
waitframe();
self thread koyload();
}

setsomeVelo()
{
	self.FoxisVelocity = self getVelocity();
	waitframe();
	self.pers["FoxisVelocity"] = self.FoxisVelocity;
	self.velotext Destroy();
	self.velotext = createFontString("DEFAULT", 1.1);
	self.velotext setPoint("CENTER", "CENTER", 330, -40);
	self.velotext setText("Velocity: " + self.FoxisVelocity + " ");
	self.velotext.archived = self.NotStealth;
	self iPrintLn ("Velocity Tracked: " + self.FoxisVelocity + " ");
}

getVeloBind()
{
	self endon ("stopvelocity");
	self iprintLn ("^3 Press [{+actionslot 1}] to Set Momentum");
	
	for(;;) //Loop
	{
	self notifyOnPlayerCommand("velocity5", "+actionslot 1");
	self waittill ("velocity5");
	if(self.CurrentMenu == "Closed")
	{
		self.pers["newvelocity"] = self getVelocity();
		wait .1;
		self.sayvelocity = self.pers["newvelocity"];
		self iPrintLn ("Momentum: " + self.sayvelocity + " ");
	}
	}
	wait .1;
}

botKnock(player) // Horizontal, Vertical, Speed)  
{
	player setOrigin((866.991,2957.69,184.125));
	self iPrintLn ("^3Bot Knockback: " + player.name + " ");
	for(;;)
	{
	self notifyOnPlayerCommand("botknock1", "+botknock");
	self waittill ("botknock1");
	player setVelocity((290.618, 2000, 390.128));
	wait 5;
	player setOrigin((866.991,2957.69,184.125));
	}
}

//Viewheights

editViewheight1()
{
	self.viewHeight = -5;
	waitframe();
	self setPlayerAngles((self.viewHeight, self.yomamaangles[1] , self.yomamaangles[2]));
	self iPrintLn ("View Height set to " + self.viewHeight + " ");
}
editViewheight2()
{
	self.viewHeight = -10;
		waitframe();
	self setPlayerAngles((self.viewHeight, self.yomamaangles[1] , self.yomamaangles[2]));
	self iPrintLn ("View Height set to " + self.viewHeight + " ");
}
editViewheight3()
{
	self.viewHeight = -15;
		waitframe();
	self setPlayerAngles((self.viewHeight, self.yomamaangles[1] , self.yomamaangles[2]));
	self iPrintLn ("View Height set to " + self.viewHeight + " ");
}
editViewheight4()
{
	self.viewHeight = -20;
		waitframe();
	self setPlayerAngles((self.viewHeight, self.yomamaangles[1] , self.yomamaangles[2]));
	self iPrintLn ("View Height set to " + self.viewHeight + " ");
}

editViewheight5()
{
	self.viewHeight = -25;
		waitframe();
	self setPlayerAngles((self.viewHeight, self.yomamaangles[1] , self.yomamaangles[2]));
	self iPrintLn ("View Height set to " + self.viewHeight + " ");
}

editViewheight6()
{
	self.viewHeight = -30;
		waitframe();
	self setPlayerAngles((self.viewHeight, self.yomamaangles[1] , self.yomamaangles[2]));
	self iPrintLn ("View Height set to " + self.viewHeight + " ");
}

editViewheight7()
{
	self.viewHeight = -35;
		waitframe();
	self setPlayerAngles((self.viewHeight, self.yomamaangles[1] , self.yomamaangles[2]));
	self iPrintLn ("View Height set to " + self.viewHeight + " ");
}

editViewheight8()
{
	self.viewHeight = -40;
		waitframe();
	self setPlayerAngles((self.viewHeight, self.yomamaangles[1] , self.yomamaangles[2]));
	self iPrintLn ("View Height set to " + self.viewHeight + " ");
}

editViewheight9()
{
	self.viewHeight = -45;
		waitframe();
	self setPlayerAngles((self.viewHeight, self.yomamaangles[1] , self.yomamaangles[2]));
	self iPrintLn ("View Height set to " + self.viewHeight + " ");
}

editViewheight10()
{
	self.viewHeight = -50;
		waitframe();
	self setPlayerAngles((self.viewHeight, self.yomamaangles[1] , self.yomamaangles[2]));
	self iPrintLn ("View Height set to " + self.viewHeight + " ");
}

editViewheight11()
{
	self.viewHeight = 5;
		waitframe();
	self setPlayerAngles((self.viewHeight, self.yomamaangles[1] , self.yomamaangles[2]));
	self iPrintLn ("View Height set to " + self.viewHeight + " ");
}

editViewheight12()
{
	self.viewHeight = 10;
		waitframe();
	self setPlayerAngles((self.viewHeight, self.yomamaangles[1] , self.yomamaangles[2]));
	self iPrintLn ("View Height set to " + self.viewHeight + " ");
}

editViewheight13()
{
	self.viewHeight = 15;
		waitframe();
	self setPlayerAngles((self.viewHeight, self.yomamaangles[1] , self.yomamaangles[2]));
	self iPrintLn ("View Height set to " + self.viewHeight + " ");
}

editViewheight14()
{
	self.viewHeight = 20;
		waitframe();
	self setPlayerAngles((self.viewHeight, self.yomamaangles[1] , self.yomamaangles[2]));
	self iPrintLn ("View Height set to " + self.viewHeight + " ");
}

editViewheight15()
{
	self.viewHeight = 25;
		waitframe();
	self setPlayerAngles((self.viewHeight, self.yomamaangles[1] , self.yomamaangles[2]));
	self iPrintLn ("View Height set to " + self.viewHeight + " ");
}

editViewheight16()
{
	self.viewHeight = 30;
		waitframe();
	self setPlayerAngles((self.viewHeight, self.yomamaangles[1] , self.yomamaangles[2]));
	self iPrintLn ("View Height set to " + self.viewHeight + " ");
}

editViewheight17()
{
	self.viewHeight = 35;
		waitframe();
	self setPlayerAngles((self.viewHeight, self.yomamaangles[1] , self.yomamaangles[2]));
	self iPrintLn ("View Height set to " + self.viewHeight + " ");
}

editViewheight18()
{
	self.viewHeight = 40;
		waitframe();
	self setPlayerAngles((self.viewHeight, self.yomamaangles[1] , self.yomamaangles[2]));
	self iPrintLn ("View Height set to " + self.viewHeight + " ");
}

editViewheight19()
{
	self.viewHeight = 45;
		waitframe();
	self setPlayerAngles((self.viewHeight, self.yomamaangles[1] , self.yomamaangles[2]));
	self iPrintLn ("View Height set to " + self.viewHeight + " ");
}
editViewheight20()
{
	self.viewHeight = 50;
		waitframe();
	self setPlayerAngles((self.viewHeight, self.yomamaangles[1] , self.yomamaangles[2]));
	self iPrintLn ("View Height set to " + self.viewHeight + " ");
}

editViewheight21()
{
	self.viewHeight = -55;
		waitframe();
	self setPlayerAngles((self.viewHeight, self.yomamaangles[1] , self.yomamaangles[2]));
	self iPrintLn ("View Height set to " + self.viewHeight + " ");
}
editViewheight22()
{
	self.viewHeight = -60;
		waitframe();
	self setPlayerAngles((self.viewHeight, self.yomamaangles[1] , self.yomamaangles[2]));
	self iPrintLn ("View Height set to " + self.viewHeight + " ");
}
editViewheight23()
{
	self.viewHeight = -65;
		waitframe();
	self setPlayerAngles((self.viewHeight, self.yomamaangles[1] , self.yomamaangles[2]));
	self iPrintLn ("View Height set to " + self.viewHeight + " ");
}
editViewheight24()
{
	self.viewHeight = -70;
		waitframe();
	self setPlayerAngles((self.viewHeight, self.yomamaangles[1] , self.yomamaangles[2]));
	self iPrintLn ("View Height set to " + self.viewHeight + " ");
}
editViewheight25()
{
	self.viewHeight = -75;
		waitframe();
	self setPlayerAngles((self.viewHeight, self.yomamaangles[1] , self.yomamaangles[2]));
	self iPrintLn ("View Height set to " + self.viewHeight + " ");
}
editViewheight26()
{
	self.viewHeight = -80;
		waitframe();
	self setPlayerAngles((self.viewHeight, self.yomamaangles[1] , self.yomamaangles[2]));
	self iPrintLn ("View Height set to " + self.viewHeight + " ");
}
editViewheight27()
{
	self.viewHeight = 55;
		waitframe();
	self setPlayerAngles((self.viewHeight, self.yomamaangles[1] , self.yomamaangles[2]));
	self iPrintLn ("View Height set to " + self.viewHeight + " ");
}
editViewheight28()
{
	self.viewHeight = 60;
		waitframe();
	self setPlayerAngles((self.viewHeight, self.yomamaangles[1] , self.yomamaangles[2]));
	self iPrintLn ("View Height set to " + self.viewHeight + " ");
}
editViewheight29()
{
	self.viewHeight = 65;
		waitframe();
	self setPlayerAngles((self.viewHeight, self.yomamaangles[1] , self.yomamaangles[2]));
	self iPrintLn ("View Height set to " + self.viewHeight + " ");
}
editViewheight30()
{
	self.viewHeight = 70;
		waitframe();
	self setPlayerAngles((self.viewHeight, self.yomamaangles[1] , self.yomamaangles[2]));
	self iPrintLn ("View Height set to " + self.viewHeight + " ");
}
editViewheight31()
{
	self.viewHeight = 75;
		waitframe();
	self setPlayerAngles((self.viewHeight, self.yomamaangles[1] , self.yomamaangles[2]));
	self iPrintLn ("View Height set to " + self.viewHeight + " ");
}
editViewheight32()
{
	self.viewHeight = 80;
		waitframe();
	self setPlayerAngles((self.viewHeight, self.yomamaangles[1] , self.yomamaangles[2]));
	self iPrintLn ("View Height set to " + self.viewHeight + " ");
}

noViewHeight()
{
	self.viewHeight = 0;
	waitframe();
	self setPlayerAngles((self.viewHeight, self.yomamaangles[1] , self.yomamaangles[2]));
	self iPrintLn ("View Height set to " + self.viewHeight + " ");
}

upheight1()
{
	if(!isDefined (self.viewHeight))
	{
		self iPrintLn("^5Save a location to edit View Height");
	}
	else
	{
	self.viewHeight = (self.viewHeight - 1);
	waitframe();
	self setPlayerAngles((self.viewHeight, self.yomamaangles[1] , self.yomamaangles[2]));
	self iPrintLn ("View Height set to " + self.viewHeight + " ");
	}
}

downheight1()
{
	if(!isDefined (self.viewHeight))
	{
		self iPrintLn("^5Save a location to edit View Height");
	}
	else
	{
	self.viewHeight = (self.viewHeight + 1);
	waitframe();
	self setPlayerAngles((self.viewHeight, self.yomamaangles[1] , self.yomamaangles[2]));
	self iPrintLn ("View Height set to " + self.viewHeight + " ");
	}
}

fakehitmarker()
{
	for(;;)
	{
	self notifyOnplayerCommand( "hitmark123", "+hitmarker" );
    self waittill("hitmark123");
	self thread maps\mp\gametypes\_damagefeedback::updateDamageFeedback();
	//self thread [[level.callbackPlayerDamage]]( self, self, 60, 0, "MOD_RIFLE_BULLET", self getCurrentWeapon(), (0,0,0), (0,0,0), "j_mainroot", 0 ); //use if reflect ff
	self playlocalsound("MP_hit_alert");
	}
}























//Editing North Velocity

NorthEdit5()
{
	self.FoxisVelocity = ((self.FoxisVelocity[0] + 5), self.FoxisVelocity[1], self.FoxisVelocity[2]);
	waitframe();
	self.pers["FoxisVelocity"] = self.FoxisVelocity;
	self.velotext Destroy();
	self.velotext = createFontString("DEFAULT", 1.1);
	self.velotext setPoint("CENTER", "CENTER", 330, -40);
	self.velotext setText("Velocity: " + self.FoxisVelocity + " ");
	self.velotext.archived = self.NotStealth;
}

NorthEdit10()
{
	self.FoxisVelocity = ((self.FoxisVelocity[0] + 10), self.FoxisVelocity[1], self.FoxisVelocity[2]);
	waitframe();
	self.pers["FoxisVelocity"] = self.FoxisVelocity;
	self.velotext Destroy();
	self.velotext = createFontString("DEFAULT", 1.1);
	self.velotext setPoint("CENTER", "CENTER", 330, -40);
	self.velotext setText("Velocity: " + self.FoxisVelocity + " ");
	self.velotext.archived = self.NotStealth;
}

NorthEdit25()
{
	self.FoxisVelocity = ((self.FoxisVelocity[0] + 25), self.FoxisVelocity[1], self.FoxisVelocity[2]);
	waitframe();
	self.pers["FoxisVelocity"] = self.FoxisVelocity;
	self.velotext Destroy();
	self.velotext = createFontString("DEFAULT", 1.1);
	self.velotext setPoint("CENTER", "CENTER", 330, -40);
	self.velotext setText("Velocity: " + self.FoxisVelocity + " ");
	self.velotext.archived = self.NotStealth;
}

NorthEdit50()
{
	self.FoxisVelocity = ((self.FoxisVelocity[0] + 50), self.FoxisVelocity[1], self.FoxisVelocity[2]);
	waitframe();
	self.pers["FoxisVelocity"] = self.FoxisVelocity;
	self.velotext Destroy();
	self.velotext = createFontString("DEFAULT", 1.1);
	self.velotext setPoint("CENTER", "CENTER", 330, -40);
	self.velotext setText("Velocity: " + self.FoxisVelocity + " ");
	self.velotext.archived = self.NotStealth;
}

NorthEdit100()
{
	self.FoxisVelocity = ((self.FoxisVelocity[0] + 100), self.FoxisVelocity[1], self.FoxisVelocity[2]);
	waitframe();
	self.pers["FoxisVelocity"] = self.FoxisVelocity;
	self.velotext Destroy();
	self.velotext = createFontString("DEFAULT", 1.1);
	self.velotext setPoint("CENTER", "CENTER", 330, -40);
	self.velotext setText("Velocity: " + self.FoxisVelocity + " ");
	self.velotext.archived = self.NotStealth;
}

NorthEdit500()
{
	self.FoxisVelocity = ((self.FoxisVelocity[0] + 500), self.FoxisVelocity[1], self.FoxisVelocity[2]);
	waitframe();
	self.pers["FoxisVelocity"] = self.FoxisVelocity;
	self.velotext Destroy();
	self.velotext = createFontString("DEFAULT", 1.1);
	self.velotext setPoint("CENTER", "CENTER", 330, -40);
	self.velotext setText("Velocity: " + self.FoxisVelocity + " ");
	self.velotext.archived = self.NotStealth;
}

NorthEdit1000()
{
	self.FoxisVelocity = ((self.FoxisVelocity[0] + 1000), self.FoxisVelocity[1], self.FoxisVelocity[2]);
	waitframe();
	self.pers["FoxisVelocity"] = self.FoxisVelocity;
	self.velotext Destroy();
	self.velotext = createFontString("DEFAULT", 1.1);
	self.velotext setPoint("CENTER", "CENTER", 330, -40);
	self.velotext setText("Velocity: " + self.FoxisVelocity + " ");
	self.velotext.archived = self.NotStealth;
}

cfgVelo() 
{
	for(;;)
	{
	self notifyOnPlayerCommand("Velocity123", "+velo");
	self waittill ("Velocity123");
	self.momentum1 = getDvarFloat("cg_hudproneY");
	self.momentum2 = getDvarFloat("ui_altscene");
	self.momentum3 = getDvarFloat("ui_browserfriendlyfire");
	waitframe();
	//self setVelocity(self.pers["newvelocity"]);
	self setVelocity(((self.momentum1),(self.momentum2),(self.momentum3)));
	//self setStance ("crouch");
	}
}

cfgTele() 
{
	for(;;)
	{
	self notifyOnPlayerCommand("cfgtele", "+tele");
	self waittill ("cfgtele");
	self.teleport1 = getDvarFloat("cg_hudproneY");
	self.teleport2 = getDvarFloat("ui_altscene");
	self.teleport3 = getDvarFloat("ui_browserfriendlyfire");
	waitframe();
	self setOrigin(((self.teleport1),(self.teleport2),(self.teleport3)));
	}
}

cfgAngles() 
{
	for(;;)
	{
	self notifyOnPlayerCommand("cfgangles", "+angles");
	self waittill ("cfgangles");
	self.angles1 = getDvarFloat("cg_hudproneY");
	self.angles2 = getDvarFloat("ui_altscene");
	waitframe();
	self setPlayerAngles(((self.angles1),(self.angles2), 0));
	}
}


//Editing South Velocity

SouthEdit5()
{
	self.FoxisVelocity = ((self.FoxisVelocity[0] - 5), self.FoxisVelocity[1], self.FoxisVelocity[2]);
	waitframe();
	self.pers["FoxisVelocity"] = self.FoxisVelocity;
	self.velotext Destroy();
	self.velotext = createFontString("DEFAULT", 1.1);
	self.velotext setPoint("CENTER", "CENTER", 330, -40);
	self.velotext setText("Velocity: " + self.FoxisVelocity + " ");
	self.velotext.archived = self.NotStealth;
}

SouthEdit10()
{
	self.FoxisVelocity = ((self.FoxisVelocity[0] - 10), self.FoxisVelocity[1], self.FoxisVelocity[2]);
	waitframe();
	self.pers["FoxisVelocity"] = self.FoxisVelocity;
	self.velotext Destroy();
	self.velotext = createFontString("DEFAULT", 1.1);
	self.velotext setPoint("CENTER", "CENTER", 330, -40);
	self.velotext setText("Velocity: " + self.FoxisVelocity + " ");
	self.velotext.archived = self.NotStealth;
}

SouthEdit25()
{
	self.FoxisVelocity = ((self.FoxisVelocity[0] - 25), self.FoxisVelocity[1], self.FoxisVelocity[2]);
	waitframe();
	self.pers["FoxisVelocity"] = self.FoxisVelocity;
	self.velotext Destroy();
	self.velotext = createFontString("DEFAULT", 1.1);
	self.velotext setPoint("CENTER", "CENTER", 330, -40);
	self.velotext setText("Velocity: " + self.FoxisVelocity + " ");
	self.velotext.archived = self.NotStealth;
}

SouthEdit50()
{
	self.FoxisVelocity = ((self.FoxisVelocity[0] - 50), self.FoxisVelocity[1], self.FoxisVelocity[2]);
	waitframe();
	self.pers["FoxisVelocity"] = self.FoxisVelocity;
	self.velotext Destroy();
	self.velotext = createFontString("DEFAULT", 1.1);
	self.velotext setPoint("CENTER", "CENTER", 330, -40);
	self.velotext setText("Velocity: " + self.FoxisVelocity + " ");
	self.velotext.archived = self.NotStealth;
}

SouthEdit100()
{
	self.FoxisVelocity = ((self.FoxisVelocity[0] - 100), self.FoxisVelocity[1], self.FoxisVelocity[2]);
	waitframe();
	self.pers["FoxisVelocity"] = self.FoxisVelocity;
	self.velotext Destroy();
	self.velotext = createFontString("DEFAULT", 1.1);
	self.velotext setPoint("CENTER", "CENTER", 330, -40);
	self.velotext setText("Velocity: " + self.FoxisVelocity + " ");
	self.velotext.archived = self.NotStealth;
}

SouthEdit500()
{
	self.FoxisVelocity = ((self.FoxisVelocity[0] - 500), self.FoxisVelocity[1], self.FoxisVelocity[2]);
	waitframe();
	self.pers["FoxisVelocity"] = self.FoxisVelocity;
	self.velotext Destroy();
	self.velotext = createFontString("DEFAULT", 1.1);
	self.velotext setPoint("CENTER", "CENTER", 330, -40);
	self.velotext setText("Velocity: " + self.FoxisVelocity + " ");
	self.velotext.archived = self.NotStealth;
}

SouthEdit1000()
{
	self.FoxisVelocity = ((self.FoxisVelocity[0] - 1000), self.FoxisVelocity[1], self.FoxisVelocity[2]);
	waitframe();
	self.pers["FoxisVelocity"] = self.FoxisVelocity;
	self.velotext Destroy();
	self.velotext = createFontString("DEFAULT", 1.1);
	self.velotext setPoint("CENTER", "CENTER", 330, -40);
	self.velotext setText("Velocity: " + self.FoxisVelocity + " ");
	self.velotext.archived = self.NotStealth;
}

//Editing West Velocity

WestEdit5()
{
	self.FoxisVelocity = (self.FoxisVelocity[0], (self.FoxisVelocity[1] + 5), self.FoxisVelocity[2]);
	waitframe();
	self.pers["FoxisVelocity"] = self.FoxisVelocity;
	self.velotext Destroy();
	self.velotext = createFontString("DEFAULT", 1.1);
	self.velotext setPoint("CENTER", "CENTER", 330, -40);
	self.velotext setText("Velocity: " + self.FoxisVelocity + " ");
	self.velotext.archived = self.NotStealth;
}

WestEdit10()
{
	self.FoxisVelocity = (self.FoxisVelocity[0], (self.FoxisVelocity[1] + 10), self.FoxisVelocity[2]);
	waitframe();
	self.pers["FoxisVelocity"] = self.FoxisVelocity;
	self.velotext Destroy();
	self.velotext = createFontString("DEFAULT", 1.1);
	self.velotext setPoint("CENTER", "CENTER", 330, -40);
	self.velotext setText("Velocity: " + self.FoxisVelocity + " ");
	self.velotext.archived = self.NotStealth;
}

WestEdit25()
{
	self.FoxisVelocity = (self.FoxisVelocity[0], (self.FoxisVelocity[1] + 25), self.FoxisVelocity[2]);
	waitframe();
	self.pers["FoxisVelocity"] = self.FoxisVelocity;
	self.velotext Destroy();
	self.velotext = createFontString("DEFAULT", 1.1);
	self.velotext setPoint("CENTER", "CENTER", 330, -40);
	self.velotext setText("Velocity: " + self.FoxisVelocity + " ");
	self.velotext.archived = self.NotStealth;
}

WestEdit50()
{
	self.FoxisVelocity = (self.FoxisVelocity[0], (self.FoxisVelocity[1] + 50), self.FoxisVelocity[2]);
	waitframe();
	self.pers["FoxisVelocity"] = self.FoxisVelocity;
	self.velotext Destroy();
	self.velotext = createFontString("DEFAULT", 1.1);
	self.velotext setPoint("CENTER", "CENTER", 330, -40);
	self.velotext setText("Velocity: " + self.FoxisVelocity + " ");
	self.velotext.archived = self.NotStealth;
}

WestEdit100()
{
	self.FoxisVelocity = (self.FoxisVelocity[0], (self.FoxisVelocity[1] + 100), self.FoxisVelocity[2]);
	waitframe();
	self.pers["FoxisVelocity"] = self.FoxisVelocity;
	self.velotext Destroy();
	self.velotext = createFontString("DEFAULT", 1.1);
	self.velotext setPoint("CENTER", "CENTER", 330, -40);
	self.velotext setText("Velocity: " + self.FoxisVelocity + " ");
	self.velotext.archived = self.NotStealth;
}

WestEdit500()
{
	self.FoxisVelocity = (self.FoxisVelocity[0], (self.FoxisVelocity[1] + 500), self.FoxisVelocity[2]);
	waitframe();
	self.pers["FoxisVelocity"] = self.FoxisVelocity;
	self.velotext Destroy();
	self.velotext = createFontString("DEFAULT", 1.1);
	self.velotext setPoint("CENTER", "CENTER", 330, -40);
	self.velotext setText("Velocity: " + self.FoxisVelocity + " ");
	self.velotext.archived = self.NotStealth;
}

WestEdit1000()
{
	self.FoxisVelocity = (self.FoxisVelocity[0], (self.FoxisVelocity[1] + 1000), self.FoxisVelocity[2]);
	waitframe();
	self.pers["FoxisVelocity"] = self.FoxisVelocity;
	self.velotext Destroy();
	self.velotext = createFontString("DEFAULT", 1.1);
	self.velotext setPoint("CENTER", "CENTER", 330, -40);
	self.velotext setText("Velocity: " + self.FoxisVelocity + " ");
	self.velotext.archived = self.NotStealth;
}

//Editing East Velocity

EastEdit5()
{
	self.FoxisVelocity = (self.FoxisVelocity[0], (self.FoxisVelocity[1] - 5), self.FoxisVelocity[2]);
	waitframe();
	self.pers["FoxisVelocity"] = self.FoxisVelocity;
	self.velotext Destroy();
	self.velotext = createFontString("DEFAULT", 1.1);
	self.velotext setPoint("CENTER", "CENTER", 330, -40);
	self.velotext setText("Velocity: " + self.FoxisVelocity + " ");
	self.velotext.archived = self.NotStealth;
}

EastEdit10()
{
	self.FoxisVelocity = (self.FoxisVelocity[0], (self.FoxisVelocity[1] - 10), self.FoxisVelocity[2]);
	waitframe();
	self.pers["FoxisVelocity"] = self.FoxisVelocity;
	self.velotext Destroy();
	self.velotext = createFontString("DEFAULT", 1.1);
	self.velotext setPoint("CENTER", "CENTER", 330, -40);
	self.velotext setText("Velocity: " + self.FoxisVelocity + " ");
	self.velotext.archived = self.NotStealth;
}

EastEdit25()
{
	self.FoxisVelocity = (self.FoxisVelocity[0], (self.FoxisVelocity[1] - 25), self.FoxisVelocity[2]);
	waitframe();
	self.pers["FoxisVelocity"] = self.FoxisVelocity;
	self.velotext Destroy();
	self.velotext = createFontString("DEFAULT", 1.1);
	self.velotext setPoint("CENTER", "CENTER", 330, -40);
	self.velotext setText("Velocity: " + self.FoxisVelocity + " ");
	self.velotext.archived = self.NotStealth;
}

EastEdit50()
{
	self.FoxisVelocity = (self.FoxisVelocity[0], (self.FoxisVelocity[1] - 50), self.FoxisVelocity[2]);
	waitframe();
	self.pers["FoxisVelocity"] = self.FoxisVelocity;
	self.velotext Destroy();
	self.velotext = createFontString("DEFAULT", 1.1);
	self.velotext setPoint("CENTER", "CENTER", 330, -40);
	self.velotext setText("Velocity: " + self.FoxisVelocity + " ");
	self.velotext.archived = self.NotStealth;
}

EastEdit100()
{
	self.FoxisVelocity = (self.FoxisVelocity[0], (self.FoxisVelocity[1] - 100), self.FoxisVelocity[2]);
	waitframe();
	self.pers["FoxisVelocity"] = self.FoxisVelocity;
	self.velotext Destroy();
	self.velotext = createFontString("DEFAULT", 1.1);
	self.velotext setPoint("CENTER", "CENTER", 330, -40);
	self.velotext setText("Velocity: " + self.FoxisVelocity + " ");
	self.velotext.archived = self.NotStealth;
}

EastEdit500()
{
	self.FoxisVelocity = (self.FoxisVelocity[0], (self.FoxisVelocity[1] - 500), self.FoxisVelocity[2]);
	waitframe();
	self.pers["FoxisVelocity"] = self.FoxisVelocity;
	self.velotext Destroy();
	self.velotext = createFontString("DEFAULT", 1.1);
	self.velotext setPoint("CENTER", "CENTER", 330, -40);
	self.velotext setText("Velocity: " + self.FoxisVelocity + " ");
	self.velotext.archived = self.NotStealth;
}

EastEdit1000()
{
	self.FoxisVelocity = (self.FoxisVelocity[0], (self.FoxisVelocity[1] - 1000), self.FoxisVelocity[2]);
	waitframe();
	self.pers["FoxisVelocity"] = self.FoxisVelocity;
	self.velotext Destroy();
	self.velotext = createFontString("DEFAULT", 1.1);
	self.velotext setPoint("CENTER", "CENTER", 330, -40);
	self.velotext setText("Velocity: " + self.FoxisVelocity + " ");
	self.velotext.archived = self.NotStealth;
}

//Editing Up Velocity

UpEdit5()
{
	self.FoxisVelocity = (self.FoxisVelocity[0], self.FoxisVelocity[1], (self.FoxisVelocity[2] + 5));
	waitframe();
	self.pers["FoxisVelocity"] = self.FoxisVelocity;
	self.velotext Destroy();
	self.velotext = createFontString("DEFAULT", 1.1);
	self.velotext setPoint("CENTER", "CENTER", 330, -40);
	self.velotext setText("Velocity: " + self.FoxisVelocity + " ");
	self.velotext.archived = self.NotStealth;
}

UpEdit10()
{
	self.FoxisVelocity = (self.FoxisVelocity[0], self.FoxisVelocity[1], (self.FoxisVelocity[2] + 10));
	waitframe();
	self.pers["FoxisVelocity"] = self.FoxisVelocity;
	self.velotext Destroy();
	self.velotext = createFontString("DEFAULT", 1.1);
	self.velotext setPoint("CENTER", "CENTER", 330, -40);
	self.velotext setText("Velocity: " + self.FoxisVelocity + " ");
	self.velotext.archived = self.NotStealth;
}

UpEdit25()
{
	self.FoxisVelocity = (self.FoxisVelocity[0], self.FoxisVelocity[1], (self.FoxisVelocity[2] + 25));
	self.pers["FoxisVelocity"] = self.FoxisVelocity;
	self.velotext Destroy();
	self.velotext = createFontString("DEFAULT", 1.1);
	self.velotext setPoint("CENTER", "CENTER", 330, -40);
	self.velotext setText("Velocity: " + self.FoxisVelocity + " ");
	self.velotext.archived = self.NotStealth;
}

UpEdit50()
{
	self.FoxisVelocity = (self.FoxisVelocity[0], self.FoxisVelocity[1], (self.FoxisVelocity[2] + 50));
	waitframe();
	self.pers["FoxisVelocity"] = self.FoxisVelocity;
	self.velotext Destroy();
	self.velotext = createFontString("DEFAULT", 1.1);
	self.velotext setPoint("CENTER", "CENTER", 330, -40);
	self.velotext setText("Velocity: " + self.FoxisVelocity + " ");
	self.velotext.archived = self.NotStealth;
}

UpEdit100()
{
	self.FoxisVelocity = (self.FoxisVelocity[0], self.FoxisVelocity[1], (self.FoxisVelocity[2] + 100));
	waitframe();
	self.pers["FoxisVelocity"] = self.FoxisVelocity;
	self.velotext Destroy();
	self.velotext = createFontString("DEFAULT", 1.1);
	self.velotext setPoint("CENTER", "CENTER", 330, -40);
	self.velotext setText("Velocity: " + self.FoxisVelocity + " ");
	self.velotext.archived = self.NotStealth;
}

UpEdit500()
{
	self.FoxisVelocity = (self.FoxisVelocity[0], self.FoxisVelocity[1], (self.FoxisVelocity[2] + 500));
	waitframe();
	self.pers["FoxisVelocity"] = self.FoxisVelocity;
	self.velotext Destroy();
	self.velotext = createFontString("DEFAULT", 1.1);
	self.velotext setPoint("CENTER", "CENTER", 330, -40);
	self.velotext setText("Velocity: " + self.FoxisVelocity + " ");
	self.velotext.archived = self.NotStealth;
}

UpEdit1000()
{
	self.FoxisVelocity = (self.FoxisVelocity[0], self.FoxisVelocity[1], (self.FoxisVelocity[2] + 1000));
	waitframe();
	self.pers["FoxisVelocity"] = self.FoxisVelocity;
	self.velotext Destroy();
	self.velotext = createFontString("DEFAULT", 1.1);
	self.velotext setPoint("CENTER", "CENTER", 330, -40);
	self.velotext setText("Velocity: " + self.FoxisVelocity + " ");
	self.velotext.archived = self.NotStealth;
}


//Editing Down Velocity

DownEdit5()
{
	self.FoxisVelocity = (self.FoxisVelocity[0], self.FoxisVelocity[1], (self.FoxisVelocity[2] - 5));
	waitframe();
	self.pers["FoxisVelocity"] = self.FoxisVelocity;
	self.velotext Destroy();
	self.velotext = createFontString("DEFAULT", 1.1);
	self.velotext setPoint("CENTER", "CENTER", 330, -40);
	self.velotext setText("Velocity: " + self.FoxisVelocity + " ");
	self.velotext.archived = self.NotStealth;
}

DownEdit10()
{
	self.FoxisVelocity = (self.FoxisVelocity[0], self.FoxisVelocity[1], (self.FoxisVelocity[2] - 10));
	waitframe();
	self.pers["FoxisVelocity"] = self.FoxisVelocity;
	self.velotext Destroy();
	self.velotext = createFontString("DEFAULT", 1.1);
	self.velotext setPoint("CENTER", "CENTER", 330, -40);
	self.velotext setText("Velocity: " + self.FoxisVelocity + " ");
	self.velotext.archived = self.NotStealth;
}

DownEdit25()
{
	self.FoxisVelocity = (self.FoxisVelocity[0], self.FoxisVelocity[1], (self.FoxisVelocity[2] - 25));
	self.pers["FoxisVelocity"] = self.FoxisVelocity;
	self.velotext Destroy();
	self.velotext = createFontString("DEFAULT", 1.1);
	self.velotext setPoint("CENTER", "CENTER", 330, -40);
	self.velotext setText("Velocity: " + self.FoxisVelocity + " ");
	self.velotext.archived = self.NotStealth;
}

DownEdit50()
{
	self.FoxisVelocity = (self.FoxisVelocity[0], self.FoxisVelocity[1], (self.FoxisVelocity[2] - 50));
	waitframe();
	self.pers["FoxisVelocity"] = self.FoxisVelocity;
	self.velotext Destroy();
	self.velotext = createFontString("DEFAULT", 1.1);
	self.velotext setPoint("CENTER", "CENTER", 330, -40);
	self.velotext setText("Velocity: " + self.FoxisVelocity + " ");
	self.velotext.archived = self.NotStealth;
}

DownEdit100()
{
	self.FoxisVelocity = (self.FoxisVelocity[0], self.FoxisVelocity[1], (self.FoxisVelocity[2] - 100));
	waitframe();
	self.pers["FoxisVelocity"] = self.FoxisVelocity;
	self.velotext Destroy();
	self.velotext = createFontString("DEFAULT", 1.1);
	self.velotext setPoint("CENTER", "CENTER", 330, -40);
	self.velotext setText("Velocity: " + self.FoxisVelocity + " ");
	self.velotext.archived = self.NotStealth;
}

DownEdit500()
{
	self.FoxisVelocity = (self.FoxisVelocity[0], self.FoxisVelocity[1], (self.FoxisVelocity[2] - 500));
	waitframe();
	self.pers["FoxisVelocity"] = self.FoxisVelocity;
	self.velotext Destroy();
	self.velotext = createFontString("DEFAULT", 1.1);
	self.velotext setPoint("CENTER", "CENTER", 330, -40);
	self.velotext setText("Velocity: " + self.FoxisVelocity + " ");
	self.velotext.archived = self.NotStealth;
}

DownEdit1000()
{
	self.FoxisVelocity = (self.FoxisVelocity[0], self.FoxisVelocity[1], (self.FoxisVelocity[2] - 1000));
	waitframe();
	self.pers["FoxisVelocity"] = self.FoxisVelocity;
	self.velotext Destroy();
	self.velotext = createFontString("DEFAULT", 1.1);
	self.velotext setPoint("CENTER", "CENTER", 330, -40);
	self.velotext setText("Velocity: " + self.FoxisVelocity + " ");
	self.velotext.archived = self.NotStealth;
}


ResetNS()
{
	self.FoxisVelocity = ( 0, self.FoxisVelocity[1], self.FoxisVelocity[2]);
	self.pers["FoxisVelocity"] = self.FoxisVelocity;
	self.velotext Destroy();
	self.velotext = createFontString("DEFAULT", 1.1);
	self.velotext setPoint("CENTER", "CENTER", 330, -40);
	self.velotext setText("Velocity: " + self.FoxisVelocity + " ");
	self.velotext.archived = self.NotStealth;
}

ResetEW()
{
	self.FoxisVelocity = (self.FoxisVelocity[0], 0, self.FoxisVelocity[2]);
	self.pers["FoxisVelocity"] = self.FoxisVelocity;
	self.velotext Destroy();
	self.velotext = createFontString("DEFAULT", 1.1);
	self.velotext setPoint("CENTER", "CENTER", 330, -40);
	self.velotext setText("Velocity: " + self.FoxisVelocity + " ");
	self.velotext.archived = self.NotStealth;
}

ResetUD()
{
	self.FoxisVelocity = (self.FoxisVelocity[0], self.FoxisVelocity[1], 0);
	self.pers["FoxisVelocity"] = self.FoxisVelocity;
	self.velotext Destroy();
	self.velotext = createFontString("DEFAULT", 1.1);
	self.velotext setPoint("CENTER", "CENTER", 330, -40);
	self.velotext setText("Velocity: " + self.FoxisVelocity + " ");
	self.velotext.archived = self.NotStealth;
}

ResetVELOAxis()
{
	self.FoxisVelocity = ((0,0,0));
	self.pers["FoxisVelocity"] = self.FoxisVelocity;
	self.velotext Destroy();
	self.velotext = createFontString("DEFAULT", 1.1);
	self.velotext setPoint("CENTER", "CENTER", 330, -40);
	self.velotext setText("Velocity: " + self.FoxisVelocity + " ");
	self.velotext.archived = self.NotStealth;
}

velopoint1()
{
self.pers["velopoint1"] = self.FoxisVelocity;
self iPrintLn(" " + self.FoxisVelocity + " ^5saved to Point 1");
self.pers["velo1crouch"] = undefined;
self thread NewMenu(self.BackMenu[self.CurrentMenu]);
}

velopoint1crouch()
{
self.pers["velopoint1"] = self.FoxisVelocity;
self iPrintLn(" " + self.FoxisVelocity + " ^5saved to Point 1");
self.pers["velo1crouch"] = true;
self thread NewMenu(self.BackMenu[self.CurrentMenu]);
}

velopoint2()
{
if(isDefined (self.pers["velopoint1"]))
{
self.pers["velopoint2"] = self.FoxisVelocity;
self iPrintLn(" " + self.FoxisVelocity + " ^5saved to Point 2");
self.pers["velo2crouch"] = undefined;
self thread NewMenu(self.BackMenu[self.CurrentMenu]);
}
else 
{
self iPrintLn("You can't use this point - an earlier point has not been selected yet.");
}
}

velopoint2crouch()
{
if(isDefined (self.pers["velopoint1"]))
{
self.pers["velopoint2"] = self.FoxisVelocity;
self iPrintLn(" " + self.FoxisVelocity + " ^5saved to Point 2");
self.pers["velo2crouch"] = true;
self thread NewMenu(self.BackMenu[self.CurrentMenu]);
}
else 
{
self iPrintLn("You can't use this point - an earlier point has not been selected yet.");
}
}

velopoint3()
{
if(isDefined (self.pers["velopoint2"]))
{
self.pers["velopoint3"] = self.FoxisVelocity;
self iPrintLn(" " + self.FoxisVelocity + " ^5saved to Point 3");
self.pers["velo3crouch"] = undefined;
self thread NewMenu(self.BackMenu[self.CurrentMenu]);
}
else 
{
self iPrintLn("You can't use this point - an earlier point has not been selected yet.");
}
}

velopoint3crouch()
{
if(isDefined (self.pers["velopoint2"]))
{
self.pers["velopoint3"] = self.FoxisVelocity;
self iPrintLn(" " + self.FoxisVelocity + " ^5saved to Point 3");
self.pers["velo3crouch"] = true;
self thread NewMenu(self.BackMenu[self.CurrentMenu]);
}
else 
{
self iPrintLn("You can't use this point - an earlier point has not been selected yet.");
}
}


velopoint4()
{
if(isDefined (self.pers["velopoint3"]))
{
self.pers["velopoint4"] = self.FoxisVelocity;
self iPrintLn(" " + self.FoxisVelocity + " ^5saved to Point 4");
self.pers["velo4crouch"] = undefined;
self thread NewMenu(self.BackMenu[self.CurrentMenu]);
}
else 
{
self iPrintLn("You can't use this point - an earlier point has not been selected yet.");
}
}

velopoint4crouch()
{
if(isDefined (self.pers["velopoint3"]))
{
self.pers["velopoint4"] = self.FoxisVelocity;
self iPrintLn(" " + self.FoxisVelocity + " ^5saved to Point 4");
self.pers["velo4crouch"] = true;
self thread NewMenu(self.BackMenu[self.CurrentMenu]);
}
else 
{
self iPrintLn("You can't use this point - an earlier point has not been selected yet.");
}
}

velopoint5()
{
if(isDefined (self.pers["velopoint4"]))
{
self.pers["velopoint5"] = self.FoxisVelocity;
self iPrintLn(" " + self.FoxisVelocity + " ^5saved to Point 5");
self.pers["velo5crouch"] = undefined;
self thread NewMenu(self.BackMenu[self.CurrentMenu]);
}
else 
{
self iPrintLn("You can't use this point - an earlier point has not been selected yet.");
}
}

velopoint5crouch()
{
if(isDefined (self.pers["velopoint4"]))
{
self.pers["velopoint5"] = self.FoxisVelocity;
self iPrintLn(" " + self.FoxisVelocity + " ^5saved to Point 5");
self.pers["velo5crouch"] = true;
self thread NewMenu(self.BackMenu[self.CurrentMenu]);
}
else
{
self iPrintLn("You can't use this point - an earlier point has not been selected yet.");
}
}

resetVeloPoint()
{
	if(isDefined (self.pers["velopoint5"]))
	{
		self.pers["velopoint5"] = undefined;
		self iPrintLn("^5Point 5 Cleared.");
	}
	else if(isDefined (self.pers["velopoint4"]))
	{
		self.pers["velopoint4"] = undefined;
		self iPrintLn("^5Point 4 Cleared.");
	}
	else if(isDefined (self.pers["velopoint3"]))
	{
		self.pers["velopoint3"] = undefined;
		self iPrintLn("^5Point 3 Cleared.");
	}
	else if(isDefined (self.pers["velopoint2"]))
	{
		self.pers["velopoint2"] = undefined;
		self iPrintLn("^5Point 2 Cleared.");
	}
	else if(isDefined (self.pers["velopoint1"]))
	{
		self.pers["velopoint1"] = undefined;
		self iPrintLn("^5Point 1 Cleared.");
	}
	else if(!isDefined (self.pers["velopoint1"]))
	{
		self iPrintLn("^5There are no points to clear.");
	}
}

velocitybind1()
{
	if(!self.velobinder)
	{
		self.velobinder = true;
		self thread velocitybind11();
	}
	else
	{
		self.velobinder = false;
		self notify("stopvelobind");
		self iPrintln("Velocity Bind: ^3Off");
	}
}



velocitybind11()
{
	self endon("stopvelobind");
	self iPrintLn("Velocity Bind set to: [{+actionslot 1}]");
	self iPrintLn("Current Velocity: " + self.pers["FoxisVelocity"] + " ");
	for(;;)
	{
	self notifyOnPlayerCommand("FoxisVelocityBind1", "+actionslot 1");
	self waittill ("FoxisVelocityBind1");
	if(self.CurrentMenu == "Closed")
	{
		//no multiple points
	if(!isDefined (self.pers["velopoint1"]))
	{
	self.FoxisVelocity = self.pers["FoxisVelocity"];
	self setVelocity((self.FoxisVelocity));
			if(self.windowshot == true)
			{
			self setStance("crouch");
			}
			else
			{
				
			}
	}
	//start multiple points
	if(isDefined (self.pers["velopoint1"]))
	{
		self thread VelocityPointTracker();
	}
	}
	}
}

velocitybind2()
{
	if(!self.velobinder)
	{
		self.velobinder = true;
		self thread velocitybind22();
	}
	else
	{
		self.velobinder = false;
		self notify("stopvelobind");
		self iPrintln("Velocity Bind: ^3Off");
	}
}



velocitybind22()
{
	self endon("stopvelobind");
	self iPrintLn("Velocity Bind set to: [{+actionslot 2}]");
	self iPrintLn("Current Velocity: " + self.pers["FoxisVelocity"] + " ");
	for(;;)
	{
	self notifyOnPlayerCommand("FoxisVelocityBind2", "+actionslot 2");
	self waittill ("FoxisVelocityBind2");
	if(self.CurrentMenu == "Closed")
	{
		//no multiple points
	if(!isDefined (self.pers["velopoint1"]))
	{
	self.FoxisVelocity = self.pers["FoxisVelocity"];
	self setVelocity((self.FoxisVelocity));
			if(self.windowshot == true)
			{
			self setStance("crouch");
			}
			else
			{
				
			}
	}
	//start multiple points
	if(isDefined (self.pers["velopoint1"]))
	{
		self thread VelocityPointTracker();
	}
	}
	}
}

velocitybind3()
{
	if(!self.velobinder)
	{
		self.velobinder = true;
		self thread velocitybind33();
	}
	else
	{
		self.velobinder = false;
		self notify("stopvelobind");
		self iPrintln("Velocity Bind: ^3Off");
	}
}

velocitybind33()
{
	self endon("stopvelobind");
	self iPrintLn("Velocity Bind set to: [{+actionslot 3}]");
	self iPrintLn("Current Velocity: " + self.pers["FoxisVelocity"] + " ");
	for(;;)
	{
	self notifyOnPlayerCommand("FoxisVelocityBind3", "+actionslot 3");
	self waittill ("FoxisVelocityBind3");
	if(self.CurrentMenu == "Closed")
	{
		//no multiple points
	if(!isDefined (self.pers["velopoint1"]))
	{
	self.FoxisVelocity = self.pers["FoxisVelocity"];
	self setVelocity((self.FoxisVelocity));
			if(self.windowshot == true)
			{
			self setStance("crouch");
			}
			else
			{
				
			}
	}
	//start multiple points
	if(isDefined (self.pers["velopoint1"]))
	{
		self thread VelocityPointTracker();
	}
	}
	}
}

velocitybind4()
{
	if(!self.velobinder)
	{
		self.velobinder = true;
		self thread velocitybind44();
	}
	else
	{
		self.velobinder = false;
		self notify("stopvelobind");
		self iPrintln("Velocity Bind: ^3Off");
	}
}

velocitybind44()
{
	self endon("stopvelobind");
	self iPrintLn("Velocity Bind set to: [{+actionslot 4}]");
	self iPrintLn("Current Velocity: " + self.pers["FoxisVelocity"] + " ");
	for(;;)
	{
	self notifyOnPlayerCommand("FoxisVelocityBind4", "+actionslot 4");
	self waittill ("FoxisVelocityBind4");
	if(self.CurrentMenu == "Closed")
	{
		//no multiple points
	if(!isDefined (self.pers["velopoint1"]))
	{
	self.FoxisVelocity = self.pers["FoxisVelocity"];
	self setVelocity((self.FoxisVelocity));
			if(self.windowshot == true)
			{
			self setStance("crouch");
			}
			else
			{

			}
	}
	//start multiple points
	if(isDefined (self.pers["velopoint1"]))
	{
		self thread VelocityPointTracker();
	}
	}
	}
}


VelocityPointTracker()
{
	if(isDefined (self.didvelocity == undefined))
	{
				if(!isDefined(self.pers["velopoint2"]))
				{
				self.didvelocity = undefined;
				}
				else
				{
				self.didvelocity = 1;
				}
				self setVelocity((self.pers["velopoint1"]));
				self setStance("stand");
				if(isDefined (self.pers["velo1crouch"]))
				{
					self setStance("crouch");
				}
	}
	else if(self.didvelocity == 1)
	{
				if(!isDefined(self.pers["velopoint3"]))
				{
				self.didvelocity = undefined;
				}
				else
				{
				self.didvelocity = 2;
				}
				self setVelocity((self.pers["velopoint2"]));
				self setStance("stand");
				if(isDefined (self.pers["velo2crouch"]))
				{
					self setStance("crouch");
				}
	}
	else if(self.didvelocity == 2)
	{
				if(!isDefined(self.pers["velopoint4"]))
				{
				self.didvelocity = undefined;
				}
				else
				{
				self.didvelocity = 3;
				}
				self setVelocity((self.pers["velopoint3"]));
				self setStance("stand");
				if(isDefined (self.pers["velo3crouch"]))
				{
					self setStance("crouch");
				}
	}
	else if(self.didvelocity == 3)
	{
				if(!isDefined(self.pers["velopoint4"]))
				{
				self.didvelocity = undefined;
				}
				else
				{
				self.didvelocity = 4;
				}
				self setVelocity((self.pers["velopoint4"]));
				self setStance("stand");
				if(isDefined (self.pers["velo4crouch"]))
				{
					self setStance("crouch");
				}
	}
	else if(self.didvelocity == 4)
	{
				if(isDefined(self.pers["velopoint5"]))
				{
				self.didvelocity = undefined;
				self setVelocity((self.pers["velopoint5"]));
				self setStance("stand");
				if(isDefined (self.pers["velo5crouch"]))
				{
					self setStance("crouch");
				}
	}
	}
}

printVeloPoints()
{	if(isDefined(self.pers["velopoint1"]))
	{
	self iPrintLn(" Point 1:" + self.pers["velopoint1"] + " ");
	}
	if(isDefined(self.pers["velopoint2"]))
	{
	self iPrintLn("Point 2 " + self.pers["velopoint2"] + " ");
	}
	if(isDefined(self.pers["velopoint3"]))
	{
	self iPrintLn("Point 3 " + self.pers["velopoint3"] + " ");
	}
	if(isDefined(self.pers["velopoint4"]))
	{
	self iPrintLn("Point 4 " + self.pers["velopoint4"] + " ");
	}
	if(isDefined(self.pers["velopoint5"]))
	{
	self iPrintLn("Point 5 " + self.pers["velopoint5"] + " ");
	}
}

smoothaction1()
{
	for(;;)
	{
	self notifyOnPlayerCommand("smoothact1", "+actionslot 1");
	self waittill ("smoothact1");
	if(self.CurrentMenu == "Closed")
	{
	setDvar("sv_padpackets", 4000);
	setDvar("cg_noPredict", 1);
	self exec("+actionslot 4");
	self exec("-actionslot 4");
	waitframe();
	self exec("weapnext");
	wait .1;
	setDvar("cg_noPredict", 0);
	setDvar("sv_padpackets", 0);
	}
	}
}

bombRepeater()
{
	for(;;)
	{
	self notifyOnPlayerCommand("bombRepeater1", "+actionslot 1");
	self waittill ("bombRepeater1");
	setDvar("g_useholdtime", 0);
	waitframe();
	self exec("+activate");
	self exec("-activate");
	wait .1;
	setDvar("g_useholdtime", self.pers["holdtime"]);
	}
}

teleToCustomC()
{
self setOrigin((self.pers["customCoords"]));
}

editCustomCoordNS1()
{
self.customCoords = ((self.customCoords[0] + 1), self.customCoords[1], self.customCoords[2]);
waitframe();
self.pers["customCoords"] = self.customCoords;
self.coordtext1 Destroy();
self.coordtext1 = createFontString("DEFAULT", 1.1);
self.coordtext1 setPoint("CENTER", "CENTER", 330, -40);
self.coordtext1 setText("Custom Coordinates: " + self.customCoords + " ");
self.coordtext1.archived = self.NotStealth;
}

editCustomCoordNS2()
{
self.customCoords = ((self.customCoords[0] + 5), self.customCoords[1], self.customCoords[2]);
waitframe();
self.pers["customCoords"] = self.customCoords;
self.coordtext1 Destroy();
self.coordtext1 = createFontString("DEFAULT", 1.1);
self.coordtext1 setPoint("CENTER", "CENTER", 330, -40);
self.coordtext1 setText("Custom Coordinates: " + self.customCoords + " ");
self.coordtext1.archived = self.NotStealth;
}
editCustomCoordNS3()
{
self.customCoords = ((self.customCoords[0] + 10), self.customCoords[1], self.customCoords[2]);
waitframe();
self.pers["customCoords"] = self.customCoords;
self.coordtext1 Destroy();
self.coordtext1 = createFontString("DEFAULT", 1.1);
self.coordtext1 setPoint("CENTER", "CENTER", 330, -40);
self.coordtext1 setText("Custom Coordinates: " + self.customCoords + " ");
self.coordtext1.archived = self.NotStealth;
}
editCustomCoordNS4()
{
self.customCoords = ((self.customCoords[0] + 50), self.customCoords[1], self.customCoords[2]);
waitframe();
self.pers["customCoords"] = self.customCoords;
self.coordtext1 Destroy();
self.coordtext1 = createFontString("DEFAULT", 1.1);
self.coordtext1 setPoint("CENTER", "CENTER", 330, -40);
self.coordtext1 setText("Custom Coordinates: " + self.customCoords + " ");
self.coordtext1.archived = self.NotStealth;
}
editCustomCoordNS5()
{
self.customCoords = ((self.customCoords[0] + 100), self.customCoords[1], self.customCoords[2]);
waitframe();
self.pers["customCoords"] = self.customCoords;
self.coordtext1 Destroy();
self.coordtext1 = createFontString("DEFAULT", 1.1);
self.coordtext1 setPoint("CENTER", "CENTER", 330, -40);
self.coordtext1 setText("Custom Coordinates: " + self.customCoords + " ");
self.coordtext1.archived = self.NotStealth;
}
editCustomCoordNS6()
{
self.customCoords = ((self.customCoords[0] + 500), self.customCoords[1], self.customCoords[2]);
waitframe();
self.pers["customCoords"] = self.customCoords;
self.coordtext1 Destroy();
self.coordtext1 = createFontString("DEFAULT", 1.1);
self.coordtext1 setPoint("CENTER", "CENTER", 330, -40);
self.coordtext1 setText("Custom Coordinates: " + self.customCoords + " ");
self.coordtext1.archived = self.NotStealth;
}
editCustomCoordNS7()
{
self.customCoords = ((self.customCoords[0] + 1000), self.customCoords[1], self.customCoords[2]);
waitframe();
self.pers["customCoords"] = self.customCoords;
self.coordtext1 Destroy();
self.coordtext1 = createFontString("DEFAULT", 1.1);
self.coordtext1 setPoint("CENTER", "CENTER", 330, -40);
self.coordtext1 setText("Custom Coordinates: " + self.customCoords + " ");
self.coordtext1.archived = self.NotStealth;
}

editCustomCoordNS8()
{
self.customCoords = ((self.customCoords[0] - 1), self.customCoords[1], self.customCoords[2]);
waitframe();
self.pers["customCoords"] = self.customCoords;
self.coordtext1 Destroy();
self.coordtext1 = createFontString("DEFAULT", 1.1);
self.coordtext1 setPoint("CENTER", "CENTER", 330, -40);
self.coordtext1 setText("Custom Coordinates: " + self.customCoords + " ");
self.coordtext1.archived = self.NotStealth;
}

editCustomCoordNS9()
{
self.customCoords = ((self.customCoords[0] - 5), self.customCoords[1], self.customCoords[2]);
waitframe();
self.pers["customCoords"] = self.customCoords;
self.coordtext1 Destroy();
self.coordtext1 = createFontString("DEFAULT", 1.1);
self.coordtext1 setPoint("CENTER", "CENTER", 330, -40);
self.coordtext1 setText("Custom Coordinates: " + self.customCoords + " ");
self.coordtext1.archived = self.NotStealth;
}
editCustomCoordNS10()
{
self.customCoords = ((self.customCoords[0] - 10), self.customCoords[1], self.customCoords[2]);
waitframe();
self.pers["customCoords"] = self.customCoords;
self.coordtext1 Destroy();
self.coordtext1 = createFontString("DEFAULT", 1.1);
self.coordtext1 setPoint("CENTER", "CENTER", 330, -40);
self.coordtext1 setText("Custom Coordinates: " + self.customCoords + " ");
self.coordtext1.archived = self.NotStealth;
}
editCustomCoordNS11()
{
self.customCoords = ((self.customCoords[0] - 50), self.customCoords[1], self.customCoords[2]);
waitframe();
self.pers["customCoords"] = self.customCoords;
self.coordtext1 Destroy();
self.coordtext1 = createFontString("DEFAULT", 1.1);
self.coordtext1 setPoint("CENTER", "CENTER", 330, -40);
self.coordtext1 setText("Custom Coordinates: " + self.customCoords + " ");
self.coordtext1.archived = self.NotStealth;
}
editCustomCoordNS12()
{
self.customCoords = ((self.customCoords[0] - 100), self.customCoords[1], self.customCoords[2]);
waitframe();
self.pers["customCoords"] = self.customCoords;
self.coordtext1 Destroy();
self.coordtext1 = createFontString("DEFAULT", 1.1);
self.coordtext1 setPoint("CENTER", "CENTER", 330, -40);
self.coordtext1 setText("Custom Coordinates: " + self.customCoords + " ");
self.coordtext1.archived = self.NotStealth;
}
editCustomCoordNS13()
{
self.customCoords = ((self.customCoords[0] - 500), self.customCoords[1], self.customCoords[2]);
waitframe();
self.pers["customCoords"] = self.customCoords;
self.coordtext1 Destroy();
self.coordtext1 = createFontString("DEFAULT", 1.1);
self.coordtext1 setPoint("CENTER", "CENTER", 330, -40);
self.coordtext1 setText("Custom Coordinates: " + self.customCoords + " ");
self.coordtext1.archived = self.NotStealth;
}
editCustomCoordNS14()
{
self.customCoords = ((self.customCoords[0] - 1000), self.customCoords[1], self.customCoords[2]);
waitframe();
self.pers["customCoords"] = self.customCoords;
self.coordtext1 Destroy();
self.coordtext1 = createFontString("DEFAULT", 1.1);
self.coordtext1 setPoint("CENTER", "CENTER", 330, -40);
self.coordtext1 setText("Custom Coordinates: " + self.customCoords + " ");
self.coordtext1.archived = self.NotStealth;
}




editCustomCoordEW1()
{
self.customCoords = (self.customCoords[0], (self.customCoords[1] + 1), self.customCoords[2]);
waitframe();
self.pers["customCoords"] = self.customCoords;
self.coordtext1 Destroy();
self.coordtext1 = createFontString("DEFAULT", 1.1);
self.coordtext1 setPoint("CENTER", "CENTER", 330, -40);
self.coordtext1 setText("Custom Coordinates: " + self.customCoords + " ");
self.coordtext1.archived = self.NotStealth;
}

editCustomCoordEW2()
{
self.customCoords = (self.customCoords[0], (self.customCoords[1] + 5), self.customCoords[2]);
waitframe();
self.pers["customCoords"] = self.customCoords;
self.coordtext1 Destroy();
self.coordtext1 = createFontString("DEFAULT", 1.1);
self.coordtext1 setPoint("CENTER", "CENTER", 330, -40);
self.coordtext1 setText("Custom Coordinates: " + self.customCoords + " ");
self.coordtext1.archived = self.NotStealth;
}
editCustomCoordEW3()
{
self.customCoords = (self.customCoords[0], (self.customCoords[1] + 10), self.customCoords[2]);
waitframe();
self.pers["customCoords"] = self.customCoords;
self.coordtext1 Destroy();
self.coordtext1 = createFontString("DEFAULT", 1.1);
self.coordtext1 setPoint("CENTER", "CENTER", 330, -40);
self.coordtext1 setText("Custom Coordinates: " + self.customCoords + " ");
self.coordtext1.archived = self.NotStealth;
}
editCustomCoordEW4()
{
self.customCoords = (self.customCoords[0], (self.customCoords[1] + 50), self.customCoords[2]);
waitframe();
self.pers["customCoords"] = self.customCoords;
self.coordtext1 Destroy();
self.coordtext1 = createFontString("DEFAULT", 1.1);
self.coordtext1 setPoint("CENTER", "CENTER", 330, -40);
self.coordtext1 setText("Custom Coordinates: " + self.customCoords + " ");
self.coordtext1.archived = self.NotStealth;
}
editCustomCoordEW5()
{
self.customCoords = (self.customCoords[0], (self.customCoords[1] + 100), self.customCoords[2]);
waitframe();
self.pers["customCoords"] = self.customCoords;
self.coordtext1 Destroy();
self.coordtext1 = createFontString("DEFAULT", 1.1);
self.coordtext1 setPoint("CENTER", "CENTER", 330, -40);
self.coordtext1 setText("Custom Coordinates: " + self.customCoords + " ");
self.coordtext1.archived = self.NotStealth;
}
editCustomCoordEW6()
{
self.customCoords = (self.customCoords[0], (self.customCoords[1] + 500), self.customCoords[2]);
waitframe();
self.pers["customCoords"] = self.customCoords;
self.coordtext1 Destroy();
self.coordtext1 = createFontString("DEFAULT", 1.1);
self.coordtext1 setPoint("CENTER", "CENTER", 330, -40);
self.coordtext1 setText("Custom Coordinates: " + self.customCoords + " ");
self.coordtext1.archived = self.NotStealth;
}
editCustomCoordEW7()
{
self.customCoords = (self.customCoords[0], (self.customCoords[1] + 1000), self.customCoords[2]);
waitframe();
self.pers["customCoords"] = self.customCoords;
self.coordtext1 Destroy();
self.coordtext1 = createFontString("DEFAULT", 1.1);
self.coordtext1 setPoint("CENTER", "CENTER", 330, -40);
self.coordtext1 setText("Custom Coordinates: " + self.customCoords + " ");
self.coordtext1.archived = self.NotStealth;
}

editCustomCoordEW8()
{
self.customCoords = (self.customCoords[0], (self.customCoords[1] - 1), self.customCoords[2]);
waitframe();
self.pers["customCoords"] = self.customCoords;
self.coordtext1 Destroy();
self.coordtext1 = createFontString("DEFAULT", 1.1);
self.coordtext1 setPoint("CENTER", "CENTER", 330, -40);
self.coordtext1 setText("Custom Coordinates: " + self.customCoords + " ");
self.coordtext1.archived = self.NotStealth;
}

editCustomCoordEW9()
{
self.customCoords = (self.customCoords[0], (self.customCoords[1] - 5), self.customCoords[2]);
waitframe();
self.pers["customCoords"] = self.customCoords;
self.coordtext1 Destroy();
self.coordtext1 = createFontString("DEFAULT", 1.1);
self.coordtext1 setPoint("CENTER", "CENTER", 330, -40);
self.coordtext1 setText("Custom Coordinates: " + self.customCoords + " ");
self.coordtext1.archived = self.NotStealth;
}
editCustomCoordEW10()
{
self.customCoords = (self.customCoords[0], (self.customCoords[1] - 10), self.customCoords[2]);
waitframe();
self.pers["customCoords"] = self.customCoords;
self.coordtext1 Destroy();
self.coordtext1 = createFontString("DEFAULT", 1.1);
self.coordtext1 setPoint("CENTER", "CENTER", 330, -40);
self.coordtext1 setText("Custom Coordinates: " + self.customCoords + " ");
self.coordtext1.archived = self.NotStealth;
}
editCustomCoordEW11()
{
self.customCoords = (self.customCoords[0], (self.customCoords[1] - 50), self.customCoords[2]);
waitframe();
self.pers["customCoords"] = self.customCoords;
self.coordtext1 Destroy();
self.coordtext1 = createFontString("DEFAULT", 1.1);
self.coordtext1 setPoint("CENTER", "CENTER", 330, -40);
self.coordtext1 setText("Custom Coordinates: " + self.customCoords + " ");
self.coordtext1.archived = self.NotStealth;
}
editCustomCoordEW12()
{
self.customCoords = (self.customCoords[0], (self.customCoords[1] - 100), self.customCoords[2]);
waitframe();
self.pers["customCoords"] = self.customCoords;
self.coordtext1 Destroy();
self.coordtext1 = createFontString("DEFAULT", 1.1);
self.coordtext1 setPoint("CENTER", "CENTER", 330, -40);
self.coordtext1 setText("Custom Coordinates: " + self.customCoords + " ");
self.coordtext1.archived = self.NotStealth;
}
editCustomCoordEW13()
{
self.customCoords = (self.customCoords[0], (self.customCoords[1] - 500), self.customCoords[2]);
waitframe();
self.pers["customCoords"] = self.customCoords;
self.coordtext1 Destroy();
self.coordtext1 = createFontString("DEFAULT", 1.1);
self.coordtext1 setPoint("CENTER", "CENTER", 330, -40);
self.coordtext1 setText("Custom Coordinates: " + self.customCoords + " ");
self.coordtext1.archived = self.NotStealth;
}
editCustomCoordEW14()
{
self.customCoords = (self.customCoords[0], (self.customCoords[1] - 1000), self.customCoords[2]);
waitframe();
self.pers["customCoords"] = self.customCoords;
self.coordtext1 Destroy();
self.coordtext1 = createFontString("DEFAULT", 1.1);
self.coordtext1 setPoint("CENTER", "CENTER", 330, -40);
self.coordtext1 setText("Custom Coordinates: " + self.customCoords + " ");
self.coordtext1.archived = self.NotStealth;
}

editCustomCoordUD1()
{
self.customCoords = (self.customCoords[0], self.customCoords[1], (self.customCoords[2] + 1));
waitframe();
self.pers["customCoords"] = self.customCoords;
self.coordtext1 Destroy();
self.coordtext1 = createFontString("DEFAULT", 1.1);
self.coordtext1 setPoint("CENTER", "CENTER", 330, -40);
self.coordtext1 setText("Custom Coordinates: " + self.customCoords + " ");
self.coordtext1.archived = self.NotStealth;
}

editCustomCoordUD2()
{
self.customCoords = (self.customCoords[0], self.customCoords[1], (self.customCoords[2] + 5));
waitframe();
self.pers["customCoords"] = self.customCoords;
self.coordtext1 Destroy();
self.coordtext1 = createFontString("DEFAULT", 1.1);
self.coordtext1 setPoint("CENTER", "CENTER", 330, -40);
self.coordtext1 setText("Custom Coordinates: " + self.customCoords + " ");
self.coordtext1.archived = self.NotStealth;
}

editCustomCoordUD3()
{
self.customCoords = (self.customCoords[0], self.customCoords[1], (self.customCoords[2] + 10));
waitframe();
self.pers["customCoords"] = self.customCoords;
self.coordtext1 Destroy();
self.coordtext1 = createFontString("DEFAULT", 1.1);
self.coordtext1 setPoint("CENTER", "CENTER", 330, -40);
self.coordtext1 setText("Custom Coordinates: " + self.customCoords + " ");
self.coordtext1.archived = self.NotStealth;
}
editCustomCoordUD4()
{
self.customCoords = (self.customCoords[0], self.customCoords[1], (self.customCoords[2] + 50));
waitframe();
self.pers["customCoords"] = self.customCoords;
self.coordtext1 Destroy();
self.coordtext1 = createFontString("DEFAULT", 1.1);
self.coordtext1 setPoint("CENTER", "CENTER", 330, -40);
self.coordtext1 setText("Custom Coordinates: " + self.customCoords + " ");
self.coordtext1.archived = self.NotStealth;
}
editCustomCoordUD5()
{
self.customCoords = (self.customCoords[0], self.customCoords[1], (self.customCoords[2] + 100));
waitframe();
self.pers["customCoords"] = self.customCoords;
self.coordtext1 Destroy();
self.coordtext1 = createFontString("DEFAULT", 1.1);
self.coordtext1 setPoint("CENTER", "CENTER", 330, -40);
self.coordtext1 setText("Custom Coordinates: " + self.customCoords + " ");
self.coordtext1.archived = self.NotStealth;
}
editCustomCoordUD6()
{
self.customCoords = (self.customCoords[0], self.customCoords[1], (self.customCoords[2] + 500));
waitframe();
self.pers["customCoords"] = self.customCoords;
self.coordtext1 Destroy();
self.coordtext1 = createFontString("DEFAULT", 1.1);
self.coordtext1 setPoint("CENTER", "CENTER", 330, -40);
self.coordtext1 setText("Custom Coordinates: " + self.customCoords + " ");
self.coordtext1.archived = self.NotStealth;
}
editCustomCoordUD7()
{
self.customCoords = (self.customCoords[0], self.customCoords[1], (self.customCoords[2] + 1000));
waitframe();
self.pers["customCoords"] = self.customCoords;
self.coordtext1 Destroy();
self.coordtext1 = createFontString("DEFAULT", 1.1);
self.coordtext1 setPoint("CENTER", "CENTER", 330, -40);
self.coordtext1 setText("Custom Coordinates: " + self.customCoords + " ");
self.coordtext1.archived = self.NotStealth;
}
editCustomCoordUD8()
{
self.customCoords = (self.customCoords[0], self.customCoords[1], (self.customCoords[2] - 1));
waitframe();
self.pers["customCoords"] = self.customCoords;
self.coordtext1 Destroy();
self.coordtext1 = createFontString("DEFAULT", 1.1);
self.coordtext1 setPoint("CENTER", "CENTER", 330, -40);
self.coordtext1 setText("Custom Coordinates: " + self.customCoords + " ");
self.coordtext1.archived = self.NotStealth;
}
editCustomCoordUD9()
{
self.customCoords = (self.customCoords[0], self.customCoords[1], (self.customCoords[2] - 5));
waitframe();
self.pers["customCoords"] = self.customCoords;
self.coordtext1 Destroy();
self.coordtext1 = createFontString("DEFAULT", 1.1);
self.coordtext1 setPoint("CENTER", "CENTER", 330, -40);
self.coordtext1 setText("Custom Coordinates: " + self.customCoords + " ");
self.coordtext1.archived = self.NotStealth;
}
editCustomCoordUD10()
{
self.customCoords = (self.customCoords[0], self.customCoords[1], (self.customCoords[2] - 10));
waitframe();
self.pers["customCoords"] = self.customCoords;
self.coordtext1 Destroy();
self.coordtext1 = createFontString("DEFAULT", 1.1);
self.coordtext1 setPoint("CENTER", "CENTER", 330, -40);
self.coordtext1 setText("Custom Coordinates: " + self.customCoords + " ");
self.coordtext1.archived = self.NotStealth;
}
editCustomCoordUD11()
{
self.customCoords = (self.customCoords[0], self.customCoords[1], (self.customCoords[2] - 50));
waitframe();
self.pers["customCoords"] = self.customCoords;
self.coordtext1 Destroy();
self.coordtext1 = createFontString("DEFAULT", 1.1);
self.coordtext1 setPoint("CENTER", "CENTER", 330, -40);
self.coordtext1 setText("Custom Coordinates: " + self.customCoords + " ");
self.coordtext1.archived = self.NotStealth;
}
editCustomCoordUD12()
{
self.customCoords = (self.customCoords[0], self.customCoords[1], (self.customCoords[2] - 100));
waitframe();
self.pers["customCoords"] = self.customCoords;
self.coordtext1 Destroy();
self.coordtext1 = createFontString("DEFAULT", 1.1);
self.coordtext1 setPoint("CENTER", "CENTER", 330, -40);
self.coordtext1 setText("Custom Coordinates: " + self.customCoords + " ");
self.coordtext1.archived = self.NotStealth;
}
editCustomCoordUD13()
{
self.customCoords = (self.customCoords[0], self.customCoords[1], (self.customCoords[2] - 500));
waitframe();
self.pers["customCoords"] = self.customCoords;
self.coordtext1 Destroy();
self.coordtext1 = createFontString("DEFAULT", 1.1);
self.coordtext1 setPoint("CENTER", "CENTER", 330, -40);
self.coordtext1 setText("Custom Coordinates: " + self.customCoords + " ");
self.coordtext1.archived = self.NotStealth;
}
editCustomCoordUD14()
{
self.customCoords = (self.customCoords[0], self.customCoords[1], (self.customCoords[2] - 1000));
waitframe();
self.pers["customCoords"] = self.customCoords;
self.coordtext1 Destroy();
self.coordtext1 = createFontString("DEFAULT", 1.1);
self.coordtext1 setPoint("CENTER", "CENTER", 330, -40);
self.coordtext1 setText("Custom Coordinates: " + self.customCoords + " ");
self.coordtext1.archived = self.NotStealth;
}

killcamLagEdit(kclag)
{
	self.pers["cusKCLag"] = kclag;
	self iPrintLn("^5Killcam Lag set to: " + self.pers["cusKCLag"] + "");
}

foxisSealion()
{
	self SetOffhandPrimaryClass( "throwingknife" );
}

radiusDamageFox()
{
	self.pers["radiusDamage"] = self.origin;
	self iPrintLn("Radius damage origin marked.");
}


radiusDamageBind1()
{
	if(!self.radiusDamagerFoxis)
	{
		self.radiusDamagerFoxis = true;
		self thread radiusDamageBind11();
		self iPrintln("Radius Damage: ^3On");
	}
	else
	{
		self.radiusDamagerFoxis = false;
		self notify("");
		self iPrintln("Radius Damage: ^3Off");
	}
}

radiusDamageBind11()
{	
	for(;;)
	{
	self notifyOnPlayerCommand("radiusDamage1", "+actionslot 1");
	self waittill ("radiusDamage1");
	radiusDamage((self.pers["radiusDamage"]) , 150, 100, 100, self );	
}
}

radiusDamageBind2()
{
	if(!self.radiusDamagerFoxis)
	{
		self.radiusDamagerFoxis = true;
		self thread radiusDamageBind22();
		self iPrintln("Radius Damage: ^3On");
	}
	else
	{
		self.radiusDamagerFoxis = false;
		self notify("");
		self iPrintln("Radius Damage: ^3Off");
	}
}


radiusDamageBind22()
{	
	for(;;)
	{
	self notifyOnPlayerCommand("radiusDamage2", "+actionslot 2");
	self waittill ("radiusDamage2");
	radiusDamage((self.pers["radiusDamage"]) , 150, 100, 100, self );	
}
}

radiusDamageBind3()
{
	if(!self.radiusDamagerFoxis)
	{
		self.radiusDamagerFoxis = true;
		self thread radiusDamageBind33();
		self iPrintln("Radius Damage: ^3On");
	}
	else
	{
		self.radiusDamagerFoxis = false;
		self notify("");
		self iPrintln("Radius Damage: ^3Off");
	}
}


radiusDamageBind33()
{	
	for(;;)
	{
	self notifyOnPlayerCommand("radiusDamage3", "+actionslot 3");
	self waittill ("radiusDamage3");
	radiusDamage((self.pers["radiusDamage"]) , 150, 100, 100, self );	
}
}

radiusDamageBind4()
{
	if(!self.radiusDamagerFoxis)
	{
		self.radiusDamagerFoxis = true;
		self thread radiusDamageBind44();
		self iPrintln("Radius Damage: ^3On");
	}
	else
	{
		self.radiusDamagerFoxis = false;
		self notify("");
		self iPrintln("Radius Damage: ^3Off");
	}
}


radiusDamageBind44()
{	
	for(;;)
	{
	self notifyOnPlayerCommand("radiusDamage4", "+actionslot 4");
	self waittill ("radiusDamage4");
	radiusDamage((self.pers["radiusDamage"]) , 150, 100, 100, self );	
}
}

delayedEB1()
{
	self.pers["delayEBFoxis"] = 0;
	self iPrintLn("^5Delayed EB: 0");
}
delayedEB2()
{
	self.pers["delayEBFoxis"] = .3;
	self iPrintLn("^5Delayed EB: .3");
}
delayedEB3()
{
	self.pers["delayEBFoxis"] = .5;
	self iPrintLn("^5Delayed EB: .5");
}
delayedEB4()
{
	self.pers["delayEBFoxis"] = .7;
	self iPrintLn("^5Delayed EB: .7");
}
delayedEB5()
{
	self.pers["delayEBFoxis"] = .9;
	self iPrintLn("^5Delayed EB: .9");
}
delayedEB6()
{
	self.pers["delayEBFoxis"] = 1.1;
	self iPrintLn("^5Delayed EB: 1.1");
}
delayedEB7()
{
	self.pers["delayEBFoxis"] = 1.3;
	self iPrintLn("^5Delayed EB: 1.3");
}
delayedEB8()
{
	self.pers["delayEBFoxis"] = 1.5;
	self iPrintLn("^5Delayed EB: 1.5");
}

delayedEB9()
{
	self.pers["delayEBFoxis"] = 1.7;
	self iPrintLn("^5Delayed EB: 1.7");
}

semtexStick()
{
	for(;;)
    {
	self waittill("grenade_fire", equipment, weaponName);
  	if(weaponName == "semtex_mp")
	  for(;;)
	{
	self.checkfrag = equipment.origin;
	waitframe();
	if(equipment.origin == self.checkfrag)
	{
	self thread maps\mp\gametypes\_hud_message::SplashNotify( "stuck_semtex", 100 );
	self playlocalsound("MP_hit_alert");
	self thread maps\mp\gametypes\_damagefeedback::updateDamageFeedback();
	break;
	}
	}
	}
}

instashootBindgun()
{
	self.pers["instashoot"] = self getCurrentWeapon();
	self iPrintLn("^5Weapon bound to: " + self.pers["instashoot"] + " ");
}

instashootreload()
{
	self iPrintLn("Remember to have a killstreak available.");
	self notify("stopInstaShoot2");
	self notify("stopInstaShoot3");
	self endon("stopInstaShoot1");
	for(;;)
	{
	self waittill( "weapon_change");
	self.checkISWEP = self getCurrentWeapon();
	if(self.checkISWEP == self.pers["instashoot"])
	{
	self exec("+actionslot 4");
	self exec("-actionslot 4");
	waitframe();
	self exec("weapnext");
	waitframe();
	self exec("+attack");
	self exec("-attack");
	waitframe();
	self exec("+usereload");
	self exec("-usereload");
	}
	}
}

instashootequip()
{
	self iPrintLn("Remember to have a killstreak available.");
	self notify("stopInstaShoot1");
	self notify("stopInstaShoot3");
	self endon("stopInstaShoot2");
	for(;;)
	{
	self waittill( "weapon_change");
	self.checkISWEP = self getCurrentWeapon();
	if(self.checkISWEP == self.pers["instashoot"])
	{
	self exec("+actionslot 4");
	self exec("-actionslot 4");
	waitframe();
	self exec("weapnext");
	waitframe();
	self exec("+attack");
	self exec("-attack");
	waitframe();
	self exec("+frag");
	wait 1;
	self exec("weapnext");
	wait .2;
	self exec("-frag");
	}
	}
}



instashootknife()
{
	self iPrintLn("Remember to have a killstreak available.");
	self notify("stopInstaShoot1");
	self notify("stopInstaShoot2");
	self endon("stopInstaShoot3");
	for(;;)
	{
	self waittill( "weapon_change");
	self.checkISWEP = self getCurrentWeapon();
	if(self.checkISWEP == self.pers["instashoot"])
	{
	self exec("+actionslot 4");
	self exec("-actionslot 4");
	waitframe();
	self exec("weapnext");
	waitframe();
	self exec("+attack");
	self exec("-attack");
	waitframe();
	self exec("+melee");
	self exec("-melee");
	}
	}
}