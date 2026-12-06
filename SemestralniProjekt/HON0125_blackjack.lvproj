<?xml version='1.0' encoding='UTF-8'?>
<Project Type="Project" LVVersion="26008000">
	<Property Name="NI.LV.All.SaveVersion" Type="Str">26.0</Property>
	<Property Name="NI.LV.All.SourceOnly" Type="Bool">true</Property>
	<Item Name="My Computer" Type="My Computer">
		<Property Name="server.app.propertiesEnabled" Type="Bool">true</Property>
		<Property Name="server.control.propertiesEnabled" Type="Bool">true</Property>
		<Property Name="server.tcp.enabled" Type="Bool">false</Property>
		<Property Name="server.tcp.port" Type="Int">0</Property>
		<Property Name="server.tcp.serviceName" Type="Str">My Computer/VI Server</Property>
		<Property Name="server.tcp.serviceName.default" Type="Str">My Computer/VI Server</Property>
		<Property Name="server.vi.callsEnabled" Type="Bool">true</Property>
		<Property Name="server.vi.propertiesEnabled" Type="Bool">true</Property>
		<Property Name="specify.custom.address" Type="Bool">false</Property>
		<Item Name="controls" Type="Folder">
			<Item Name="karty.ctl" Type="VI" URL="../controls/karty.ctl"/>
			<Item Name="Stav.ctl" Type="VI" URL="../controls/Stav.ctl"/>
		</Item>
		<Item Name="subVI" Type="Folder">
			<Item Name="HodnotaRuky.vi" Type="VI" URL="../subVI/HodnotaRuky.vi"/>
			<Item Name="KartaInfo.vi" Type="VI" URL="../subVI/KartaInfo.vi"/>
			<Item Name="Vyhodnot.vi" Type="VI" URL="../subVI/Vyhodnot.vi"/>
			<Item Name="VytvorBalicek.vi" Type="VI" URL="../subVI/VytvorBalicek.vi"/>
			<Item Name="Zamichej.vi" Type="VI" URL="../subVI/Zamichej.vi"/>
			<Item Name="ZobrazRuku.vi" Type="VI" URL="../subVI/ZobrazRuku.vi"/>
		</Item>
		<Item Name="Main.vi" Type="VI" URL="../Main.vi"/>
		<Item Name="Dependencies" Type="Dependencies"/>
		<Item Name="Build Specifications" Type="Build"/>
	</Item>
</Project>
