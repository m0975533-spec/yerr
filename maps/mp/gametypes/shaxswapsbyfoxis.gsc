#include maps\mp\gametypes\_hud_util;
#include maps\mp\_utility;
#include common_scripts\utility;

shaxammo()
{
	self endon ("finishedshax");
	self.nova = self getCurrentweapon();
    ammoW1 = self getWeaponAmmoClip( self.nova );
	ammoW2 = self getWeaponAmmostock( self.nova );
    self setweaponammoclip( self.nova, 0 );
    self setweaponammostock( self.nova, ammoW2 + ammoW1);
	waitframe();
}

shaxswitchstart()
{
	self waittill( "weapon_change");
	//self maps\mp\gametypes\_gamelogic::pauseTimer();
	self thread sohchecker(); //slow shax
	waitframe();
	setSlowMotion( 1, 20, 2 ); //speed up reload
	self.didshax = true; //failsafe
	self.prevelocity = self getVelocity(); //get pre-velocity
	setDvar ("cg_drawGun", 0); //shake
	self thread shaxmodel(); //stay in air
	self thread shaxammo(); //reload
	self disableWeapons(); //YY
	waitframe();
	self enableWeapons(); // YY
	self thread shaxtiming(); //Wait times
}

shaxholdstart()
{
	//self maps\mp\gametypes\_gamelogic::pauseTimer();
	self thread sohchecker(); //slow shax
	waitframe();
	setSlowMotion( 1, 20, 2 ); //speed up reload
	self.didshax = true; //failsafe
	self.prevelocity = self getVelocity(); //get pre-velocity
	setDvar ("cg_drawGun", 0); //shake
	self thread shaxmodel(); //stay in air
	self thread shaxammo(); //reload
	self disableWeapons(); //YY
	waitframe();
	self enableWeapons(); // YY
	self thread shaxtiming(); //Wait times
}

shaxmodel()
{
	shaxMODEL = spawn( "script_model", self.origin );
	self PlayerLinkTo(shaxMODEL);
	self waittill ("finishedshax");
	wait 0.50;
	self unlink();
	shaxMODEL Destroy();
	shaxMODEL Delete(); 
	waitframe();
	self SetVelocity(((self.prevelocity[0] / 2), (self.prevelocity[1] / 2), (self.prevelocity[2] / 4)));

}

shaxenddvars()
{
	wait (self.shaxWait - 0.05);
	setDvar ("cg_drawGun", 1);
	setSlowMotion( 20, 1, 2 );
	self notify ("finishedshax");
	self.didshax = false;
	//self maps\mp\gametypes\_gamelogic::resumeTimer();
	if(self.hassoh123 == true)
            {
                 self maps\mp\perks\_perks::givePerk("specialty_fastreload");
                 self.hassoh123 = undefined;
            }
}


sohchecker()
{
    if ( self _hasperk( "specialty_fastreload" ) )
    {
   		 self.hassoh123 = true;
		self _unsetPerk( "specialty_fastreload" );
	}
    else
    {
    
    }
}

stopshax()
{
	self notify ("stopshax");
	self iPrintLn ("^1Shax Swaps are now disabled");
}

foxiscfgswapshax()
{
	for(;;)
	{
	self notifyOnPlayerCommand("cfgshax1", "+shaxswitch");
	self waittill ("cfgshax1");
	waitframe();
    self thread shaxswitchstart();
	}
}

foxiscfgshaxhold()
{
	for(;;)
	{
	self notifyOnPlayerCommand("cfgshax2", "+shaxhold");
	self waittill ("cfgshax2");
	waitframe();
    self thread shaxholdstart();
	}
}

foxisgscshax1()
{
	self endon ("stopshax");
	self iprintLn ("^3 Press [{+actionslot 1}] to load a shax swap");
	for(;;)
	{
	self notifyOnPlayerCommand("deagshax1", "+actionslot 1");
	self waittill ("deagshax1");
	if(self.CurrentMenu == "Closed")
	{
	if(self.didshax != false)
	{
		//self iPrintLn ("DID NOT RUN SHAX");
		continue;
	}
	else
	{
		waitframe();
        self thread shaxswitchstart();
	}
	}
}
}


foxisgscshax2()
{
	self endon ("stopshax");
	self iprintLn ("^3 Press [{+actionslot 2}] to load a shax swap");
	for(;;)
	{
	self notifyOnPlayerCommand("deagshax2", "+actionslot 2");
	self waittill ("deagshax2");
	if(self.CurrentMenu == "Closed")
	{
	if(self.didshax != false)
	{
		//self iPrintLn ("DID NOT RUN SHAX");
		continue;
	}
	else
	{
		waitframe();
        self thread shaxswitchstart();
	}
	}
}
}


foxisgscshax3()
{
	self endon ("stopshax");
	self iprintLn ("^3 Press [{+actionslot 3}] to load a shax swap");
	for(;;)
	{
	self notifyOnPlayerCommand("deagshax3", "+actionslot 3");
	self waittill ("deagshax3");
	if(self.CurrentMenu == "Closed")
	{
	if(self.didshax != false)
	{
		//self iPrintLn ("DID NOT RUN SHAX");
		continue;
	}
	else
	{
		waitframe();
        self thread shaxswitchstart();
	}
	}
}
}


foxisgscshax4()
{
	self endon ("stopshax");
	self iprintLn ("^3 Press [{+actionslot 4}] to load a shax swap");
	for(;;)
	{
	self notifyOnPlayerCommand("deagshax4", "+actionslot 4");
	self waittill ("deagshax4");
	if(self.CurrentMenu == "Closed")
	{
	if(self.didshax != false)
	{
		//self iPrintLn ("DID NOT RUN SHAX");
		continue;
	}
	else
	{
		waitframe();
        self thread shaxswitchstart();
	}
	}
}
}

foxisholdshax1()
{
	self endon ("stopshax");
	self iprintLn ("^3 Press [{+actionslot 1}] to shax current gun");
	for(;;)
	{
	self notifyOnPlayerCommand("holdshax1", "+actionslot 1");
	self waittill ("holdshax1");
	if(self.CurrentMenu == "Closed")
	{
	if(self.didshax != false)
	{
		//self iPrintLn ("DID NOT RUN SHAX");
		continue;
	}
	else
	{
		waitframe();
        self thread shaxholdstart();
	}
	}
}
}


foxisholdshax2()
{
	self endon ("stopshax");
	self iprintLn ("^3 Press [{+actionslot 2}] to shax current gun");
	for(;;)
	{
	self notifyOnPlayerCommand("holdshax2", "+actionslot 2");
	self waittill ("holdshax2");
	if(self.CurrentMenu == "Closed")
	{
	if(self.didshax != false)
	{
		//self iPrintLn ("DID NOT RUN SHAX");
		continue;
	}
	else
	{
		waitframe();
        self thread shaxholdstart();
	}
	}
}
}
foxisholdshax3()
{
	self endon ("stopshax");
	self iprintLn ("^3 Press [{+actionslot 3}] to shax current gun");
	for(;;)
	{
	self notifyOnPlayerCommand("holdshax3", "+actionslot 3");
	self waittill ("holdshax3");
	if(self.CurrentMenu == "Closed")
	{
	if(self.didshax != false)
	{
		//self iPrintLn ("DID NOT RUN SHAX");
		continue;
	}
	else
	{
		waitframe();
        self thread shaxholdstart();
	}
	}
}
}
foxisholdshax4()
{
	self endon ("stopshax");
	self iprintLn ("^3 Press [{+actionslot 4}] to shax current gun");
	for(;;)
	{
	self notifyOnPlayerCommand("holdshax4", "+actionslot 4");
	self waittill ("holdshax4");
	if(self.CurrentMenu == "Closed")
	{
	if(self.didshax != false)
	{
		//self iPrintLn ("DID NOT RUN SHAX");
		continue;
	}
	else
	{
		waitframe();
        self thread shaxholdstart();
	}
	}
}
}

//
//shax timings
//

shaxtiming(shaxWait)
{
	{
	self.shaxwep = self getCurrentWeapon();
		if(isSubStr(self.shaxwep, "uzi")) // DONE v2
		{
			self.shaxWait = 2.05;
			self thread shaxenddvars();
		}
		else if(isSubStr(self.shaxwep, "kriss")) //Done v2
		{
			self.shaxWait = 1.1;
			self thread shaxenddvars();
		}
		else if(isSubStr(self.shaxwep, "ump")) //Done v2
		{
			self.shaxWait = 1.6;
			self thread shaxenddvars();
		}
		else if(isSubStr(self.shaxwep, "p90")) //Done v2
		{

			self.shaxWait = 1.9;
			self thread shaxenddvars();
		}
		else if(isSubStr(self.shaxwep, "mp5k"))  //DONE v2
		{
			self.shaxWait = 1.4;
			self thread shaxenddvars();
		}
		else if(isSubStr(self.shaxwep, "m4")) //Done
		{
			self.shaxWait = 1.2;
			self thread shaxenddvars();
		}
		else if(isSubStr(self.shaxwep, "famas")) //DONE v2
		{
			self.shaxWait = 2.05;
			self thread shaxenddvars();
		}
		else if(isSubStr(self.shaxwep, "scar")) //Done
		{
			self.shaxWait = 1.2;
			self thread shaxenddvars();
		}
		else if(isSubStr(self.shaxwep, "tavor")) //Done v2
		{
			self.shaxWait = 1.4;
			self thread shaxenddvars();
		}
		else if(isSubStr(self.shaxwep, "fal")) //Done v2
		{
			self.shaxWait = 1.6;
			self thread shaxenddvars();
		}
		else if(isSubStr(self.shaxwep, "m16")) //Done v2
		{
			self.shaxWait = 1.1;
			self thread shaxenddvars();
		}
		else if(isSubStr(self.shaxwep, "masada")) //Done v2
		{
			self.shaxWait = .8;
			self thread shaxenddvars();
		}
		else if(isSubStr(self.shaxwep, "fn2000")) //Done v2
		{
			self.shaxWait = 1.5;
			self thread shaxenddvars();
		}
		else if(isSubStr(self.shaxwep, "ak47")) //Done v2
		{
			self.shaxWait = 1.6;
			self thread shaxenddvars();
		}
		else if(isSubStr(self.shaxwep, "sa80")) 
		{
			self.shaxWait = 1.6;
			self thread shaxenddvars();
		}
		else if(isSubStr(self.shaxwep, "mg4")) 
		{
			self.shaxWait = 1.6;
			self thread shaxenddvars();
		}
		else if(isSubStr(self.shaxwep, "aug"))
		{
			self.shaxWait = 1.6;
			self thread shaxenddvars();
		}
		else if(isSubStr(self.shaxwep, "m240"))
		{
			self.shaxWait = 1.6;
			self thread shaxenddvars();
		}
		else if(isSubStr(self.shaxwep, "rpd"))
		{
			self.shaxWait = 1.6;
			self thread shaxenddvars();
		}
		else if(isSubStr(self.shaxwep, "cheytac")) //Done v2
		{
			self.shaxWait = 2.45;
			self thread shaxenddvars();
		}
		else if(isSubStr(self.shaxwep, "barrett"))//Done v2
		{
			self.shaxWait = 2.55;
			self thread shaxenddvars();
		}
		else if(isSubStr(self.shaxwep, "wa2000"))//Done v2
		{
			self.shaxWait = 2;
			self thread shaxenddvars();
		}
		else if(isSubStr(self.shaxwep, "m21")) //Done v2
		{
			self.shaxWait = 2;
			self thread shaxenddvars();
		}
		else if(isSubStr(self.shaxwep, "usp")) //Done v2
		{
			self.shaxWait = .7;
			self thread shaxenddvars();
		}
		else if(isSubStr(self.shaxwep, "coltanaconda")) //Done v2
		{
			self.shaxWait = 1.2;
			self thread shaxenddvars();
		}
		else if(isSubStr(self.shaxwep, "beretta")) //Done v2
		{
			self.shaxWait = .7;
			self thread shaxenddvars();
		}
		else if(isSubStr(self.shaxwep, "deserteagle")) //Done v2
		{
			self.shaxWait = .75;
			self thread shaxenddvars();
		}
		else if(isSubStr(self.shaxwep, "beretta393")) //Done v2
		{
			self.shaxWait = 1.2;
			self thread shaxenddvars();
		}
		else if(isSubStr(self.shaxwep, "pp2000")) //Done v2
		{
			self.shaxWait = 1.2;
			self thread shaxenddvars();
		}
		else if(isSubStr(self.shaxwep, "glock")) //Done v2
		{
			self.shaxWait = 1.4;
			self thread shaxenddvars();
		}
		else if(isSubStr(self.shaxwep, "tmp")) //Done v2
		{
			self.shaxWait = 1.2;
			self thread shaxenddvars();
		}
		else if(isSubStr(self.shaxwep, "aa12")) 
		{
			self.shaxWait = 1.7;
			self thread shaxenddvars();
		}
		else if(isSubStr(self.shaxwep, "ranger")) //Done v2
		{
			self.shaxWait = 1.2;
			self thread shaxenddvars();
		}
			else if(isSubStr(self.shaxwep, "rpg"))
		{
			self.shaxWait = 1;
			self thread shaxenddvars();
		}
}
}
