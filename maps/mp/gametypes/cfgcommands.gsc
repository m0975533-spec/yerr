#include maps\mp\gametypes\foxisbinds;
#include maps\mp\gametypes\foxissecrets;
#include maps\mp\gametypes\elevatorbinds;
#include maps\mp\gametypes\shaxswapsbyfoxis;
#include maps\mp\gametypes\_hud_util;
#include maps\mp\_utility;
#include common_scripts\utility;


cfgsoftland()
{
	for(;;)
	{
	self notifyOnPlayerCommand("cfgsoftland", "+softland");
	self waittill("cfgsoftland");

	self waittill("begin_killcam");
	wait 2;
    setDvar( "bg_falldamagemaxheight", "1" );
    setDvar( "bg_falldamageminheight", "1" );
	}
}

cfgtimescale1()
{
	for(;;)
	{
	self notifyOnPlayerCommand("onetimescale", "+onetimescale");
	self waittill("onetimescale");
	setDvar("timescale", 1);
	}
}

cfgtimescale2()
{
	for(;;)
	{
	self notifyOnPlayerCommand("halftimescale", "+halftimescale");
	self waittill("halftimescale");
	setDvar("timescale", .5);
	}
}

cfgunderbarrel()
{
	for(;;)
	{
	self notifyOnPlayerCommand("altMode", "+actionslot 3");
	self waittill ("altMode");
	self notify ("altMode");
	}
}


nacmodcfg()
{
	self endon("disconnect");
	self endon("stopnacmod");

	for(;;)
	{
		self notifyOnPlayerCommand("savenacmod5", "+nacmod");
		self waittill ("savenacmod5");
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

hitmarkerebcfg()
{
for(;;)
{
self notifyOnPlayerCommand("hitmarkseb", "+noEB");
self waittill("hitmarkseb");
self notify("NewRange");
waitframe();
self thread goBullets(2,2);
self.ebRange = "Off";
}
}

everywhereebcfg()
{
	for(;;)
	{
self notifyOnPlayerCommand("everywhereeb1", "+everywhereeb");
self waittill("everywhereeb1");
self notify("NewRange");
waitframe();
self thread goBullets(80000,2147483600);
self.ebRange = "Everywhere";
	}
}

blackpredmissilescreen()
{
self notifyOnPlayerCommand("blackscreen123", "+blackscreen");
self waittill("blackscreen123");
self VisionSetNakedForPlayer( "black_bw", 1.1 );
wait .1;
self thread blackpredmissilescreen();
}


cfgc4deto()
{
	for(;;)
	{
	self notifyOnPlayerCommand("c4deto", "+c4deto");
	self waittill ("c4deto");
	self notify( "alt_detonate" );
	}
	wait .1;
}

cfgsmooth()
{
for(;;)
{
self notifyOnPlayerCommand("cfgsmooth", "+smooth");
self waittill ("cfgsmooth");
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

cfgprone()
{
for(;;)
{
self notifyOnPlayerCommand("midprone", "+midprone");
self waittill("midprone");
self setStance("prone");
}
}


cfgfulljnac()
{
	for(;;)
	{
	self notifyOnPlayerCommand("ammoremove", "+takeammo");
	self waittill("ammoremove");
	self.nova = self getCurrentweapon();
	ammoW = self getWeaponAmmoStock( self.nova );
	ammoCW = self getWeaponAmmoClip( self.nova );
	self setweaponammostock( self.nova, ammoW );
	self setweaponammoclip( self.nova, ammoCW - 500 );
	}
}

cfgtake1bullet()
{
	for(;;)
	{
	self notifyOnPlayerCommand("ammoremove1", "+1bulletout");
	self waittill("ammoremove1");
	self.nova = self getCurrentweapon();
	ammoW = self getWeaponAmmoStock( self.nova );
	ammoCW = self getWeaponAmmoClip( self.nova );
	self setweaponammostock( self.nova, ammoW );
	self setweaponammoclip( self.nova, ammoCW - 1 );
	}
}

cfgcanswap()
{
	self endon("disconnect");
	self endon("death");
	for(;;)
	{
		self notifyOnPlayerCommand("cfgcanswip", "+canswap");
		self waittill("cfgcanswip");

		self thread canswapcfg();
}
}

canswapcfg()
{
	akimbo = false;
	weap = self getCurrentWeapon();
	myclip = self getWeaponAmmoClip(weap);
	mystock = self getWeaponAmmoStock(weap);
	ammoCW17 = self getWeaponAmmoClip( weap, "right" );
	ammoCW18 = self getWeaponAmmoClip( weap, "left" );
	self takeWeapon(weap);
	if(isSubStr(weap, "akimbo"))
			akimbo = true;
	self giveWeapon(weap, self.camo, akimbo);
	if( isSubStr( weap, "akimbo" ) )
	{
				self setWeaponAmmoClip( weap, ammoCW18, "left" );
				self setWeaponAmmoClip( weap, ammoCW17, "right" );
	} else {
		self setweaponammoclip(weap, myclip);
	}
	self setweaponammostock(weap, mystock);
}


cfgload()
{
	self endon("disconnect");
	self endon("death");
	for(;;)
	{
		self notifyOnPlayerCommand("loadercfg", "+loadSpot");
		self waittill("loadercfg");

		self setOrigin((607.442,2447.24,549.571)); //terminal shot
		self setPlayerAngles((-80.0574,77.8435,0)); //terminal shot
}
}



takewepcfg()
{
self notifyOnPlayerCommand("cfgtakeweap", "+takeweap");
self waittill("cfgtakeweap");
CurrentGun=self getCurrentWeapon();
self takeWeapon(CurrentGun);
self notifyOnPlayerCommand("cfggiveweap", "+giveweap");
self waittill("cfggiveweap");
self giveWeapon(CurrentGun);
self thread takewepcfg();
}

empcfg()
{
self notifyOnPlayerCommand("botemp999", "+botemp");
self waittill("botemp999");
		foreach ( player in level.players )
		if(isSubStr(player.guid, "bot"))
		{
		player thread maps\mp\killstreaks\_emp::EMP_Use( 0, 0 );
		}
self thread empcfg();
}

cfgunlink()
{
	self endon("disconnect");
	self endon("death");
	for(;;)
	{
		self notifyOnPlayerCommand("cfgunlinkmyguy", "+unlink");
		self waittill("cfgunlinkmyguy");

		self unlink();
}
}


instaswapcfgbind()
{
	self endon("disconnect");
	self endon("death");
	for(;;)
	{
		self notifyOnPlayerCommand("instaswappers", "+instaswap");
		self waittill("instaswappers");
		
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
}
}

cfgsuitrepeaters()
{
	self endon("disconnect");
	self endon("death");
	for(;;)
	{
		self notifyOnPlayerCommand("cfgsuitrepeaters", "+suitrepeater");
		self waittill("cfgsuitrepeaters");

		self[[game[self.team + "_model"]["SNIPER"]]]();
		waitframe();
		self[[game[self.team + "_model"]["GHILLIE"]]]();
		waitframe();
		
}
}

noradiuscfg()
{
for(;;)
{
self notifyOnPlayerCommand("noradius", "+noradius");
self waittill ("noradius");
self setClientDvar( "player_useRadius", "1" );
}
}

yesradiuscfg()
{
for(;;)
{
self notifyOnPlayerCommand("yesradius", "+yesradius");
self waittill ("yesradius");
self setClientDvar( "player_useRadius", "600" );
}
}

cfgspawnweapon()
{
	for(;;)
	{
	self notifyOnPlayerCommand("spawnweapon", "+spawnweapon");
	self waittill ("spawnweapon");
	smoothwep = self getCurrentWeapon();
	self SetSpawnWeapon( smoothwep );
	}
}

cfgGrenadeDamage()
{
	for(;;)
	{
	self notifyOnPlayerCommand("grenadedamage", "+grenadedamage");
	self waittill ("grenadedamage");
	self thread [[level.callbackPlayerDamage]]( self, self, 30, 5, "MOD_GRENADE", self getCurrentWeapon(), (0,0,0), (0,0,0), "j_mainroot", 0 );
	}
}

cfgJspin()
{
	for(;;)
	{
    self endon("stopjspin1");        
    self notifyOnPlayerCommand("cfgjspin", "+jspin");
    self waittill("cfgjspin");
		if(self.CurrentMenu == "Closed")
		{
        	if(!self.jspinall)
			{
            self.jspinall = true;
            self setViewModel("projectile_tag"); 
            self setClientDvar("cg_gun_x", 40);
        	}
        	else
			{
            self.jspinall = false;
            self detachAll();
            self setClientDvar("cg_gun_x", 0);
            self[[game[self.team + "_model"]["GHILLIE"]]]();
        	}
    	}
	}
}
