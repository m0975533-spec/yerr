#include maps\mp\gametypes\_hud_util;
#include maps\mp\_utility;
#include common_scripts\utility;
#include maps\mp\gametypes\foxisbinds;

unbindelebind()
{
self iprintln ("^1Elevators unbound");
self notify ("endelevdpad");
}

elevatorcfg()
{
	for(;;)
	{
	self notifyOnPlayerCommand("elevatorcfg", "+elevate");
	self waittill ("elevatorcfg");
	self setOrigin ( self.pers["boundelev"] );
	}
}



elevatordpadbind1()
{
self endon ("endelevdpad");
self iprintln ("^5Press [{+actionslot 1}] to go into a selected elevator");
	for(;;)
	{
	self notifyOnPlayerCommand("elevatordpadup", "+actionslot 1");
	self waittill ("elevatordpadup");
			if(self.CurrentMenu == "Closed")
	{
	self setVelocity(( 0, 0, 0));
	self setOrigin (self.pers["boundelev"]);
	}
	wait .01;
}}

elevatordpadbind2()
{
self endon ("endelevdpad");
self iprintln ("^5Press [{+actionslot 2}] to go into a selected elevator");
	for(;;)
	{
	self notifyOnPlayerCommand("elevatordpaddown", "+actionslot 2");
	self waittill ("elevatordpaddown");
	if (self GetStance() != "crouch")
	{
			if(self.CurrentMenu == "Closed")
	{
	self setVelocity(( 0, 0, 0));
	self setOrigin (self.pers["boundelev"]);
	}
	wait .01;
	}
}}

elevatordpadbind3()
{
self endon ("endelevdpad");
self iprintln ("^5Press [{+actionslot 3}] to go into a selected elevator");
	for(;;)
	{
	self notifyOnPlayerCommand("elevatordpadleft", "+actionslot 3");
	self waittill ("elevatordpadleft");
	if (self GetStance() != "crouch")
	{
			if(self.CurrentMenu == "Closed")
	{
	self setVelocity(( 0, 0, 0));
	self setOrigin (self.pers["boundelev"]);
	}
	wait .01;
	}
}}

elevatordpadbind4()
{
self endon ("endelevdpad");
self iprintln ("^5Press [{+actionslot 4}] to go into a selected elevator");
	for(;;)
	{
	self notifyOnPlayerCommand("elevatordpadright", "+actionslot 4");
	self waittill ("elevatordpadright");
			if(self.CurrentMenu == "Closed")
	{
	self setVelocity(( 0, 0, 0));
	self setOrigin (self.pers["boundelev"]);
	}
	wait .01;
}
}

terminalele1()
{
			self iprintln ("Elevator Bound: Select a DPAD or run +elevate");
            if (getdvar("mapname") == "mp_terminal")
				self setOrigin ((550, 4625, 92));
				self waitframe();
				self.pers["boundelev"] = self.origin;
				self waitframe();
				self thread KoyLoad();
}

terminalele2()
{
self iprintln ("Elevator Bound: Select a DPAD or run +elevate");
            if (getdvar("mapname") == "mp_terminal")
                self setOrigin((550, 4625, 250));
				self waitframe();
				self.pers["boundelev"] = self.origin;
				self waitframe();
				self thread KoyLoad();
}

terminalele3()
{
self iprintln ("Elevator Bound: Select a DPAD or run +elevate");
            if (getdvar("mapname") == "mp_terminal")
                self setOrigin((1285, 4753, 96));
				self waitframe();
				self.pers["boundelev"] = self.origin;
				self waitframe();
				self thread KoyLoad();
}

terminalele4()
{
self iprintln ("Elevator Bound: Select a DPAD or run +elevate");
            if (getdvar("mapname") == "mp_terminal")
                self setOrigin((2223, 4233, 48));
				self waitframe();
				self.pers["boundelev"] = self.origin;
				self waitframe();
				self thread KoyLoad();
}

terminalele5()
{
self iprintln ("Elevator Bound: Select a DPAD or run +elevate");
            if (getdvar("mapname") == "mp_terminal")
                self setOrigin((1285, 4753, 300));
				self waitframe();
				self.pers["boundelev"] = self.origin;
				self waitframe();
				self thread KoyLoad();

}

terminalele6()
{
self iprintln ("Elevator Bound: Select a DPAD or run +elevate");
            if (getdvar("mapname") == "mp_terminal")
                self setOrigin((1195.26, 4799, 233.167));
				self waitframe();
				self.pers["boundelev"] = self.origin;
				self waitframe();
				self thread KoyLoad();

}

terminalele7()
{
self iprintln ("Elevator Bound: Select a DPAD or run +elevate");
            if (getdvar("mapname") == "mp_terminal")
                self setOrigin((-187.461, 5543, 224.125));
				self waitframe();
				self.pers["boundelev"] = self.origin;
				self waitframe();
				self thread KoyLoad();
}

terminalele8()
{
self iprintln ("Elevator Bound: Select a DPAD or run +elevate");
            if (getdvar("mapname") == "mp_terminal")
                self setOrigin((-187.53, 5535, 369.163));
				self waitframe();
				self.pers["boundelev"] = self.origin;
				self waitframe();
				self thread KoyLoad();
}

highriseele1()
{
self iprintln ("Elevator Bound: Select a DPAD or run +elevate");
            if (getdvar("mapname") == "mp_highrise")
                self setOrigin((17, 6903, 3048));
				self waitframe();
				self.pers["boundelev"] = self.origin;
				self waitframe();
				self thread KoyLoad();
}

derailele1()
{
self iprintln ("Elevator Bound: Select a DPAD or run +elevate");
            if (getdvar("mapname") == "mp_derail")
                self setOrigin((2112, 3812, 325));
				self waitframe();
				self.pers["boundelev"] = self.origin;
				self waitframe();
				self thread KoyLoad();
}

derailele2()
{
self iprintln ("Elevator Bound: Select a DPAD or run +elevate");
            if (getdvar("mapname") == "mp_derail")
                self setOrigin((-1963, -1538, 95));
				self waitframe();
				self.pers["boundelev"] = self.origin;
				self waitframe();
				self thread KoyLoad();
}

karachiele1()
{
self iprintln ("Elevator Bound: Select a DPAD or run +elevate");
            if (getdvar("mapname") == "mp_checkpoint")
                self setOrigin((242, 1871, 118));
				self waitframe();
				self.pers["boundelev"] = self.origin;
				self waitframe();
				self thread KoyLoad();
}

karachiele2()
{
self iprintln ("Elevator Bound: Select a DPAD or run +elevate");
            if (getdvar("mapname") == "mp_checkpoint")
                self setOrigin((-1487, 587, 178));
				self waitframe();
				self.pers["boundelev"] = self.origin;
				self waitframe();
				self thread KoyLoad();
}

karachiele3()
{
self iprintln ("Elevator Bound: Select a DPAD or run +elevate");
            if (getdvar("mapname") == "mp_checkpoint")
                self setOrigin((-1535, -557, 53));
				self waitframe();
				self.pers["boundelev"] = self.origin;
				self waitframe();
				self thread KoyLoad();
}

quarryele1()
{
self iprintln ("Elevator Bound: Select a DPAD or run +elevate");
            if (getdvar("mapname") == "mp_quarry")
                self setOrigin((-4025, -167, -115));
				self waitframe();
				self.pers["boundelev"] = self.origin;
				self waitframe();
				self thread KoyLoad();
}

stormele1()
{
self iprintln ("Elevator Bound: Select a DPAD or run +elevate");
            if (getdvar("mapname") == "mp_storm")
                self setOrigin((1277, 1361, 56));
				self waitframe();
				self.pers["boundelev"] = self.origin;
				self waitframe();
				self thread KoyLoad();
}

crashele1()
{
self iprintln ("Elevator Bound: Select a DPAD or run +elevate");
            if (getdvar("mapname") == "mp_crash")
                self setOrigin((1184.26, 1341, 203.011));
				self waitframe();
				self.pers["boundelev"] = self.origin;
				self waitframe();
				self thread KoyLoad();
}

favelaele1()
{
self iprintln ("Elevator Bound: Select a DPAD or run +elevate");
            if (getdvar("mapname") == "mp_favela")
                self setOrigin((-1693.65, 727, 108.125));
				self waitframe();
				self.pers["boundelev"] = self.origin;
				self waitframe();
				self thread KoyLoad();
}

afghanele1()
{
self iprintln ("Elevator Bound: Select a DPAD or run +elevate");
            if (getdvar("mapname") == "mp_afghan")
                self setOrigin((2391, -141.758, 180.207));
				self waitframe();
				self.pers["boundelev"] = self.origin;
				self waitframe();
				self thread KoyLoad();
}

subbaseele1()
{
self iprintln ("Elevator Bound: Select a DPAD or run +elevate");
            if (getdvar("mapname") == "mp_subbase")
                self setOrigin((521, -909.306, 308.159));
				self waitframe();
				self.pers["boundelev"] = self.origin;
				self waitframe();
				self thread KoyLoad();
}

subbaseele2()
{
self iprintln ("Elevator Bound: Select a DPAD or run +elevate");
            if (getdvar("mapname") == "mp_subbase")
                self setOrigin((-297, 434.506, 281.897));
				self waitframe();
				self.pers["boundelev"] = self.origin;
				self waitframe();
				self thread KoyLoad();
}

invasionele1()
{
self iprintln ("Elevator Bound: Select a DPAD or run +elevate");
            if (getdvar("mapname") == "mp_invasion")
                self setOrigin((-3001, -1129.37, 336.812));
				self waitframe();
				self.pers["boundelev"] = self.origin;
				self waitframe();
				self thread KoyLoad();
}

invasionele2()
{
self iprintln ("Elevator Bound: Select a DPAD or run +elevate");
            if (getdvar("mapname") == "mp_invasion")
                self setOrigin((-3359, -1202.66, 335.159));
				self waitframe();
				self.pers["boundelev"] = self.origin;
				self waitframe();
				self thread KoyLoad();
}

trailerparkele1()
{
self iprintln ("Elevator Bound: Select a DPAD or run +elevate");
            if (getdvar("mapname") == "mp_trailerpark")
                self setOrigin((1441, 277.048, -0.608121));
				self waitframe();
				self.pers["boundelev"] = self.origin;
				self waitframe();
				self thread KoyLoad();
}

salvageele1()
{
self iprintln ("Elevator Bound: Select a DPAD or run +elevate");
            if (getdvar("mapname") == "mp_compact")
                self setOrigin((2403.55, 2273, 76.1124));
				self waitframe();
				self.pers["boundelev"] = self.origin;
				self waitframe();
				self thread KoyLoad();
}

salvageele2()
{
self iprintln ("Elevator Bound: Select a DPAD or run +elevate");
            if (getdvar("mapname") == "mp_compact")
                self setOrigin((1634.45, 1137, 44.1668));
				self waitframe();
				self.pers["boundelev"] = self.origin;
				self waitframe();
				self thread KoyLoad();
}
