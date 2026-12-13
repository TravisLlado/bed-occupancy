<?xml version="1.0" encoding="utf-8"?>
<!DOCTYPE eagle SYSTEM "eagle.dtd">
<eagle version="9.6.2">
<drawing>
<settings>
<setting alwaysvectorfont="no"/>
<setting verticaltext="up"/>
</settings>
<grid distance="0.1" unitdist="inch" unit="inch" style="lines" multiple="1" display="no" altdistance="0.01" altunitdist="inch" altunit="inch"/>
<layers>
<layer number="1" name="Top" color="4" fill="1" visible="no" active="no"/>
<layer number="16" name="Bottom" color="1" fill="1" visible="no" active="no"/>
<layer number="17" name="Pads" color="2" fill="1" visible="no" active="no"/>
<layer number="18" name="Vias" color="2" fill="1" visible="no" active="no"/>
<layer number="19" name="Unrouted" color="6" fill="1" visible="no" active="no"/>
<layer number="20" name="Dimension" color="24" fill="1" visible="no" active="no"/>
<layer number="21" name="tPlace" color="7" fill="1" visible="no" active="no"/>
<layer number="22" name="bPlace" color="7" fill="1" visible="no" active="no"/>
<layer number="23" name="tOrigins" color="15" fill="1" visible="no" active="no"/>
<layer number="24" name="bOrigins" color="15" fill="1" visible="no" active="no"/>
<layer number="25" name="tNames" color="7" fill="1" visible="no" active="no"/>
<layer number="26" name="bNames" color="7" fill="1" visible="no" active="no"/>
<layer number="27" name="tValues" color="7" fill="1" visible="no" active="no"/>
<layer number="28" name="bValues" color="7" fill="1" visible="no" active="no"/>
<layer number="29" name="tStop" color="7" fill="3" visible="no" active="no"/>
<layer number="30" name="bStop" color="7" fill="6" visible="no" active="no"/>
<layer number="31" name="tCream" color="7" fill="4" visible="no" active="no"/>
<layer number="32" name="bCream" color="7" fill="5" visible="no" active="no"/>
<layer number="33" name="tFinish" color="6" fill="3" visible="no" active="no"/>
<layer number="34" name="bFinish" color="6" fill="6" visible="no" active="no"/>
<layer number="35" name="tGlue" color="7" fill="4" visible="no" active="no"/>
<layer number="36" name="bGlue" color="7" fill="5" visible="no" active="no"/>
<layer number="37" name="tTest" color="7" fill="1" visible="no" active="no"/>
<layer number="38" name="bTest" color="7" fill="1" visible="no" active="no"/>
<layer number="39" name="tKeepout" color="4" fill="11" visible="no" active="no"/>
<layer number="40" name="bKeepout" color="1" fill="11" visible="no" active="no"/>
<layer number="41" name="tRestrict" color="4" fill="10" visible="no" active="no"/>
<layer number="42" name="bRestrict" color="1" fill="10" visible="no" active="no"/>
<layer number="43" name="vRestrict" color="2" fill="10" visible="no" active="no"/>
<layer number="44" name="Drills" color="7" fill="1" visible="no" active="no"/>
<layer number="45" name="Holes" color="7" fill="1" visible="no" active="no"/>
<layer number="46" name="Milling" color="3" fill="1" visible="no" active="no"/>
<layer number="47" name="Measures" color="7" fill="1" visible="no" active="no"/>
<layer number="48" name="Document" color="7" fill="1" visible="no" active="no"/>
<layer number="49" name="Reference" color="7" fill="1" visible="no" active="no"/>
<layer number="51" name="tDocu" color="7" fill="1" visible="no" active="no"/>
<layer number="52" name="bDocu" color="7" fill="1" visible="no" active="no"/>
<layer number="88" name="SimResults" color="9" fill="1" visible="yes" active="yes"/>
<layer number="89" name="SimProbes" color="9" fill="1" visible="yes" active="yes"/>
<layer number="90" name="Modules" color="5" fill="1" visible="yes" active="yes"/>
<layer number="91" name="Nets" color="2" fill="1" visible="yes" active="yes"/>
<layer number="92" name="Busses" color="1" fill="1" visible="yes" active="yes"/>
<layer number="93" name="Pins" color="2" fill="1" visible="no" active="yes"/>
<layer number="94" name="Symbols" color="4" fill="1" visible="yes" active="yes"/>
<layer number="95" name="Names" color="7" fill="1" visible="yes" active="yes"/>
<layer number="96" name="Values" color="7" fill="1" visible="yes" active="yes"/>
<layer number="97" name="Info" color="7" fill="1" visible="yes" active="yes"/>
<layer number="98" name="Guide" color="6" fill="1" visible="yes" active="yes"/>
</layers>
<schematic xreflabel="%F%N/%S.%C%R" xrefpart="/%S.%C%R">
<libraries>
<library name="travis_esp32">
<packages>
<package name="ESP32-C3_SUPERMINI">
<pad name="P21" x="-7.62" y="3.175" drill="0.9" shape="square"/>
<pad name="P20" x="-7.62" y="5.715" drill="0.9" shape="square"/>
<pad name="P10" x="-7.62" y="8.255" drill="0.9" shape="square"/>
<pad name="P09" x="-7.62" y="10.795" drill="0.9" shape="square"/>
<pad name="P08" x="-7.62" y="13.335" drill="0.9" shape="square"/>
<pad name="P07" x="-7.62" y="15.875" drill="0.9" shape="square"/>
<pad name="P06" x="-7.62" y="18.415" drill="0.9" shape="square"/>
<pad name="P05" x="-7.62" y="20.955" drill="0.9" shape="square"/>
<pad name="P00" x="7.62" y="3.175" drill="0.9" shape="square"/>
<pad name="P01" x="7.62" y="5.715" drill="0.9" shape="square"/>
<pad name="P02" x="7.62" y="8.255" drill="0.9" shape="square"/>
<pad name="P03" x="7.62" y="10.795" drill="0.9" shape="square"/>
<pad name="P04" x="7.62" y="13.335" drill="0.9" shape="square"/>
<pad name="3.3V" x="7.62" y="15.875" drill="0.9" shape="square"/>
<pad name="GND" x="7.62" y="18.415" drill="0.9" shape="square"/>
<pad name="5V" x="7.62" y="20.955" drill="0.9" shape="square"/>
<wire x1="-9.2075" y1="0" x2="-9.2075" y2="22.225" width="0.127" layer="21"/>
<wire x1="-9.2075" y1="22.225" x2="-4.445" y2="22.225" width="0.127" layer="21"/>
<wire x1="-4.445" y1="22.225" x2="4.445" y2="22.225" width="0.127" layer="21"/>
<wire x1="4.445" y1="22.225" x2="9.2075" y2="22.225" width="0.127" layer="21"/>
<wire x1="9.2075" y1="22.225" x2="9.2075" y2="0" width="0.127" layer="21"/>
<wire x1="9.2075" y1="0" x2="7.5" y2="0" width="0.127" layer="21"/>
<wire x1="7.5" y1="0" x2="2.5" y2="0" width="0.127" layer="21"/>
<wire x1="2.5" y1="0" x2="-2.5" y2="0" width="0.127" layer="21"/>
<wire x1="-2.5" y1="0" x2="-7.5" y2="0" width="0.127" layer="21"/>
<wire x1="-7.5" y1="0" x2="-9.2075" y2="0" width="0.127" layer="21"/>
<wire x1="4.445" y1="22.225" x2="4.445" y2="24.765" width="0.127" layer="21"/>
<wire x1="4.445" y1="24.765" x2="-4.445" y2="24.765" width="0.127" layer="21"/>
<wire x1="-4.445" y1="24.765" x2="-4.445" y2="22.225" width="0.127" layer="21"/>
<rectangle x1="-9.2075" y1="0" x2="9.2075" y2="22.225" layer="39"/>
<rectangle x1="-4.445" y1="22.225" x2="4.445" y2="24.765" layer="39"/>
<smd name="P05_" x="-8.7122" y="20.955" dx="1" dy="1.4" layer="1"/>
<smd name="5V_" x="8.7122" y="20.955" dx="1" dy="1.4" layer="1"/>
<smd name="P06_" x="-8.7122" y="18.415" dx="1" dy="1.4" layer="1"/>
<smd name="P07_" x="-8.7122" y="15.875" dx="1" dy="1.4" layer="1"/>
<smd name="P08_" x="-8.7122" y="13.335" dx="1" dy="1.4" layer="1"/>
<smd name="P09_" x="-8.7122" y="10.795" dx="1" dy="1.4" layer="1"/>
<smd name="P10_" x="-8.7122" y="8.255" dx="1" dy="1.4" layer="1"/>
<smd name="P20_" x="-8.7122" y="5.715" dx="1" dy="1.4" layer="1"/>
<smd name="P21_" x="-8.7122" y="3.175" dx="1" dy="1.4" layer="1"/>
<smd name="GND_" x="8.7122" y="18.415" dx="1" dy="1.4" layer="1"/>
<smd name="3.3V_" x="8.7122" y="15.875" dx="1" dy="1.4" layer="1"/>
<smd name="P04_" x="8.7122" y="13.335" dx="1" dy="1.4" layer="1"/>
<smd name="P03_" x="8.7122" y="10.795" dx="1" dy="1.4" layer="1"/>
<smd name="P02_" x="8.7122" y="8.255" dx="1" dy="1.4" layer="1"/>
<smd name="P01_" x="8.7122" y="5.715" dx="1" dy="1.4" layer="1"/>
<smd name="P00_" x="8.7122" y="3.175" dx="1" dy="1.4" layer="1"/>
<rectangle x1="-2.5" y1="0" x2="2.5" y2="2" layer="41"/>
<rectangle x1="-2.5" y1="0" x2="2.5" y2="2" layer="42"/>
<wire x1="-2.5" y1="0" x2="-2.5" y2="2" width="0.127" layer="21"/>
<wire x1="-2.5" y1="2" x2="2.5" y2="2" width="0.127" layer="21"/>
<wire x1="2.5" y1="2" x2="2.5" y2="0" width="0.127" layer="21"/>
<wire x1="-7.5" y1="0" x2="-7.5" y2="2" width="0.127" layer="21"/>
<wire x1="-7.5" y1="2" x2="-2.5" y2="7" width="0.127" layer="21" curve="-90"/>
<wire x1="-2.5" y1="7" x2="2.5" y2="7" width="0.127" layer="21"/>
<wire x1="2.5" y1="7" x2="7.5" y2="2" width="0.127" layer="21" curve="-90"/>
<wire x1="7.5" y1="2" x2="7.5" y2="0" width="0.127" layer="21"/>
<wire x1="7.5" y1="0" x2="2.5" y2="-5" width="0.127" layer="21" curve="-90"/>
<wire x1="2.5" y1="-5" x2="-2.5" y2="-5" width="0.127" layer="21"/>
<wire x1="-2.5" y1="-5" x2="-7.5" y2="0" width="0.127" layer="21" curve="-90"/>
<wire x1="-7.5" y1="2" x2="-2.5" y2="7" width="0.127" layer="22" curve="-90"/>
<wire x1="-2.5" y1="7" x2="2.5" y2="7" width="0.127" layer="22"/>
<wire x1="2.5" y1="7" x2="7.5" y2="2" width="0.127" layer="22" curve="-90"/>
<wire x1="7.5" y1="2" x2="7.5" y2="0" width="0.127" layer="22"/>
<wire x1="7.5" y1="0" x2="2.5" y2="-5" width="0.127" layer="22" curve="-90"/>
<wire x1="2.5" y1="-5" x2="-2.5" y2="-5" width="0.127" layer="22"/>
<wire x1="-2.5" y1="-5" x2="-7.5" y2="0" width="0.127" layer="22" curve="-90"/>
<wire x1="-7.5" y1="0" x2="-7.5" y2="2" width="0.127" layer="22"/>
</package>
</packages>
<symbols>
<symbol name="ESP32-C3_SUPERMINI">
<pin name="P21" x="-2.54" y="2.54" visible="pin" length="short"/>
<pin name="P20" x="-2.54" y="5.08" visible="pin" length="short"/>
<pin name="P10" x="-2.54" y="7.62" visible="pin" length="short"/>
<pin name="P09" x="-2.54" y="10.16" visible="pin" length="short"/>
<pin name="P08" x="-2.54" y="12.7" visible="pin" length="short"/>
<pin name="P07" x="-2.54" y="15.24" visible="pin" length="short"/>
<pin name="P06" x="-2.54" y="17.78" visible="pin" length="short"/>
<pin name="P05" x="-2.54" y="20.32" visible="pin" length="short"/>
<pin name="P00" x="17.78" y="2.54" visible="pin" length="short" rot="R180"/>
<pin name="P01" x="17.78" y="5.08" visible="pin" length="short" rot="R180"/>
<pin name="P02" x="17.78" y="7.62" visible="pin" length="short" rot="R180"/>
<pin name="P03" x="17.78" y="10.16" visible="pin" length="short" rot="R180"/>
<pin name="P04" x="17.78" y="12.7" visible="pin" length="short" rot="R180"/>
<pin name="3.3V" x="17.78" y="15.24" visible="pin" length="short" rot="R180"/>
<pin name="GND" x="17.78" y="17.78" visible="pin" length="short" rot="R180"/>
<pin name="5V" x="17.78" y="20.32" visible="pin" length="short" rot="R180"/>
<wire x1="0" y1="0" x2="15.24" y2="0" width="0.254" layer="94"/>
<wire x1="15.24" y1="0" x2="15.24" y2="22.86" width="0.254" layer="94"/>
<wire x1="15.24" y1="22.86" x2="12.7" y2="22.86" width="0.254" layer="94"/>
<wire x1="12.7" y1="22.86" x2="2.54" y2="22.86" width="0.254" layer="94"/>
<wire x1="2.54" y1="22.86" x2="0" y2="22.86" width="0.254" layer="94"/>
<wire x1="0" y1="22.86" x2="0" y2="0" width="0.254" layer="94"/>
<wire x1="2.54" y1="22.86" x2="2.54" y2="25.4" width="0.254" layer="94"/>
<wire x1="2.54" y1="25.4" x2="12.7" y2="25.4" width="0.254" layer="94"/>
<wire x1="12.7" y1="25.4" x2="12.7" y2="22.86" width="0.254" layer="94"/>
<text x="7.62" y="-1.524" size="1.27" layer="95" font="vector" align="center">ESP32-C3</text>
<wire x1="2.032" y1="11.684" x2="6.604" y2="11.684" width="0.1778" layer="95"/>
<wire x1="6.604" y1="11.684" x2="6.604" y2="13.716" width="0.1778" layer="95"/>
<wire x1="6.604" y1="13.716" x2="2.032" y2="13.716" width="0.1778" layer="95"/>
<wire x1="2.032" y1="13.716" x2="2.032" y2="11.684" width="0.1778" layer="95"/>
</symbol>
</symbols>
<devicesets>
<deviceset name="ESP32-C3_SUPERMINI">
<gates>
<gate name="G$1" symbol="ESP32-C3_SUPERMINI" x="-7.62" y="0"/>
</gates>
<devices>
<device name="" package="ESP32-C3_SUPERMINI">
<connects>
<connect gate="G$1" pin="3.3V" pad="3.3V 3.3V_"/>
<connect gate="G$1" pin="5V" pad="5V 5V_"/>
<connect gate="G$1" pin="GND" pad="GND GND_"/>
<connect gate="G$1" pin="P00" pad="P00 P00_"/>
<connect gate="G$1" pin="P01" pad="P01 P01_"/>
<connect gate="G$1" pin="P02" pad="P02 P02_"/>
<connect gate="G$1" pin="P03" pad="P03 P03_"/>
<connect gate="G$1" pin="P04" pad="P04 P04_"/>
<connect gate="G$1" pin="P05" pad="P05 P05_"/>
<connect gate="G$1" pin="P06" pad="P06 P06_"/>
<connect gate="G$1" pin="P07" pad="P07 P07_"/>
<connect gate="G$1" pin="P08" pad="P08 P08_"/>
<connect gate="G$1" pin="P09" pad="P09 P09_"/>
<connect gate="G$1" pin="P10" pad="P10 P10_"/>
<connect gate="G$1" pin="P20" pad="P20 P20_"/>
<connect gate="G$1" pin="P21" pad="P21 P21_"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
</devices>
</deviceset>
</devicesets>
</library>
<library name="travis_generic">
<packages>
<package name="0603">
<smd name="P$1" x="0.825" y="0" dx="0.8" dy="1" layer="1"/>
<smd name="P$2" x="-0.825" y="0" dx="0.8" dy="1" layer="1"/>
<wire x1="-0.425" y1="0.45" x2="0.425" y2="0.45" width="0.127" layer="21"/>
<wire x1="0.425" y1="-0.45" x2="-0.425" y2="-0.45" width="0.127" layer="21"/>
<text x="0" y="0.9" size="0.7" layer="21" font="vector" align="center">&gt;NAME</text>
<rectangle x1="-0.425" y1="-0.5" x2="0.425" y2="0.5" layer="39"/>
</package>
<package name="HOLES_2">
<pad name="P1" x="0" y="0" drill="0.9"/>
<pad name="P2" x="2.54" y="0" drill="0.9"/>
<wire x1="-1.016" y1="1.016" x2="3.556" y2="1.016" width="0.127" layer="21"/>
<wire x1="3.556" y1="1.016" x2="3.556" y2="-1.016" width="0.127" layer="21"/>
<wire x1="3.556" y1="-1.016" x2="-1.016" y2="-1.016" width="0.127" layer="21"/>
<wire x1="-1.016" y1="-1.016" x2="-1.016" y2="1.016" width="0.127" layer="21"/>
<text x="1.27" y="1.524" size="0.7" layer="25" font="vector" align="center">&gt;NAME</text>
</package>
</packages>
<symbols>
<symbol name="RES">
<pin name="P$1" x="-5.08" y="0" visible="off" length="short"/>
<pin name="P$2" x="5.08" y="0" visible="off" length="short" rot="R180"/>
<text x="0" y="2.54" size="1.778" layer="95" font="vector" align="center">&gt;NAME</text>
<wire x1="-2.54" y1="0" x2="-2.286" y2="1.016" width="0.254" layer="94"/>
<wire x1="-2.286" y1="1.016" x2="-1.778" y2="-1.016" width="0.254" layer="94"/>
<wire x1="-1.778" y1="-1.016" x2="-1.27" y2="1.016" width="0.254" layer="94"/>
<wire x1="-1.27" y1="1.016" x2="-0.762" y2="-1.016" width="0.254" layer="94"/>
<wire x1="-0.762" y1="-1.016" x2="-0.254" y2="1.016" width="0.254" layer="94"/>
<wire x1="-0.254" y1="1.016" x2="0.254" y2="-1.016" width="0.254" layer="94"/>
<wire x1="0.254" y1="-1.016" x2="0.762" y2="1.016" width="0.254" layer="94"/>
<wire x1="0.762" y1="1.016" x2="1.27" y2="-1.016" width="0.254" layer="94"/>
<wire x1="1.27" y1="-1.016" x2="1.778" y2="1.016" width="0.254" layer="94"/>
<wire x1="1.778" y1="1.016" x2="2.286" y2="-1.016" width="0.254" layer="94"/>
<wire x1="2.286" y1="-1.016" x2="2.54" y2="0" width="0.254" layer="94"/>
</symbol>
<symbol name="CAP">
<pin name="P$1" x="-5.08" y="0" visible="off" length="short"/>
<pin name="P$2" x="2.54" y="0" visible="off" length="short" rot="R180"/>
<wire x1="-1.778" y1="0" x2="-2.54" y2="0" width="0.1524" layer="94"/>
<wire x1="-0.762" y1="0" x2="0" y2="0" width="0.1524" layer="94"/>
<text x="-1.778" y="3.302" size="1.778" layer="95" font="vector" align="center">&gt;NAME</text>
<wire x1="-1.778" y1="1.778" x2="-1.778" y2="-1.778" width="0.254" layer="94"/>
<wire x1="-0.762" y1="-1.778" x2="-0.762" y2="1.778" width="0.254" layer="94"/>
</symbol>
<symbol name="PINS_2">
<pin name="P$1" x="-2.54" y="2.54" visible="pin" length="short"/>
<pin name="P$2" x="-2.54" y="5.08" visible="pin" length="short"/>
<wire x1="0" y1="0" x2="12.7" y2="0" width="0.254" layer="94"/>
<wire x1="12.7" y1="0" x2="12.7" y2="7.62" width="0.254" layer="94"/>
<wire x1="12.7" y1="7.62" x2="0" y2="7.62" width="0.254" layer="94"/>
<wire x1="0" y1="7.62" x2="0" y2="0" width="0.254" layer="94"/>
<text x="5.08" y="10.16" size="1.778" layer="95" font="vector" align="center">&gt;NAME</text>
</symbol>
</symbols>
<devicesets>
<deviceset name="RES_0603">
<gates>
<gate name="G$1" symbol="RES" x="0" y="0"/>
</gates>
<devices>
<device name="" package="0603">
<connects>
<connect gate="G$1" pin="P$1" pad="P$1"/>
<connect gate="G$1" pin="P$2" pad="P$2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="CAP_0603">
<gates>
<gate name="G$1" symbol="CAP" x="0" y="0"/>
</gates>
<devices>
<device name="" package="0603">
<connects>
<connect gate="G$1" pin="P$1" pad="P$1"/>
<connect gate="G$1" pin="P$2" pad="P$2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="PINS_2">
<gates>
<gate name="G$1" symbol="PINS_2" x="0" y="0"/>
</gates>
<devices>
<device name="" package="HOLES_2">
<connects>
<connect gate="G$1" pin="P$1" pad="P1"/>
<connect gate="G$1" pin="P$2" pad="P2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
</devices>
</deviceset>
</devicesets>
</library>
</libraries>
<attributes>
</attributes>
<variantdefs>
</variantdefs>
<classes>
<class number="0" name="default" width="0" drill="0">
</class>
</classes>
<parts>
<part name="U$1" library="travis_esp32" deviceset="ESP32-C3_SUPERMINI" device=""/>
<part name="R4" library="travis_generic" deviceset="RES_0603" device=""/>
<part name="R3" library="travis_generic" deviceset="RES_0603" device=""/>
<part name="R2" library="travis_generic" deviceset="RES_0603" device=""/>
<part name="R1" library="travis_generic" deviceset="RES_0603" device=""/>
<part name="C4" library="travis_generic" deviceset="CAP_0603" device=""/>
<part name="C3" library="travis_generic" deviceset="CAP_0603" device=""/>
<part name="C2" library="travis_generic" deviceset="CAP_0603" device=""/>
<part name="C1" library="travis_generic" deviceset="CAP_0603" device=""/>
<part name="N1" library="travis_generic" deviceset="PINS_2" device=""/>
<part name="N2" library="travis_generic" deviceset="PINS_2" device=""/>
<part name="N3" library="travis_generic" deviceset="PINS_2" device=""/>
<part name="N4" library="travis_generic" deviceset="PINS_2" device=""/>
</parts>
<sheets>
<sheet>
<plain>
</plain>
<instances>
<instance part="U$1" gate="G$1" x="17.78" y="0" smashed="yes"/>
<instance part="R4" gate="G$1" x="58.42" y="55.88" smashed="yes">
<attribute name="NAME" x="58.42" y="58.42" size="1.778" layer="95" font="vector" align="center"/>
</instance>
<instance part="R3" gate="G$1" x="58.42" y="40.64" smashed="yes">
<attribute name="NAME" x="58.42" y="43.18" size="1.778" layer="95" font="vector" align="center"/>
</instance>
<instance part="R2" gate="G$1" x="58.42" y="25.4" smashed="yes">
<attribute name="NAME" x="58.42" y="27.94" size="1.778" layer="95" font="vector" align="center"/>
</instance>
<instance part="R1" gate="G$1" x="58.42" y="10.16" smashed="yes">
<attribute name="NAME" x="58.42" y="12.7" size="1.778" layer="95" font="vector" align="center"/>
</instance>
<instance part="C4" gate="G$1" x="58.42" y="50.8" smashed="yes">
<attribute name="NAME" x="56.642" y="54.102" size="1.778" layer="95" font="vector" align="center"/>
</instance>
<instance part="C3" gate="G$1" x="58.42" y="35.56" smashed="yes">
<attribute name="NAME" x="56.642" y="38.862" size="1.778" layer="95" font="vector" align="center"/>
</instance>
<instance part="C2" gate="G$1" x="58.42" y="20.32" smashed="yes">
<attribute name="NAME" x="56.642" y="23.622" size="1.778" layer="95" font="vector" align="center"/>
</instance>
<instance part="C1" gate="G$1" x="58.42" y="5.08" smashed="yes">
<attribute name="NAME" x="56.642" y="8.382" size="1.778" layer="95" font="vector" align="center"/>
</instance>
<instance part="N1" gate="G$1" x="73.66" y="12.7" smashed="yes">
<attribute name="NAME" x="78.74" y="22.86" size="1.778" layer="95" font="vector" align="center"/>
</instance>
<instance part="N2" gate="G$1" x="73.66" y="27.94" smashed="yes">
<attribute name="NAME" x="78.74" y="38.1" size="1.778" layer="95" font="vector" align="center"/>
</instance>
<instance part="N3" gate="G$1" x="73.66" y="43.18" smashed="yes">
<attribute name="NAME" x="78.74" y="53.34" size="1.778" layer="95" font="vector" align="center"/>
</instance>
<instance part="N4" gate="G$1" x="73.66" y="58.42" smashed="yes">
<attribute name="NAME" x="78.74" y="68.58" size="1.778" layer="95" font="vector" align="center"/>
</instance>
</instances>
<busses>
</busses>
<nets>
<net name="3.3V" class="0">
<segment>
<pinref part="U$1" gate="G$1" pin="3.3V"/>
<wire x1="35.56" y1="15.24" x2="40.64" y2="15.24" width="0.1524" layer="91"/>
<wire x1="40.64" y1="15.24" x2="40.64" y2="63.5" width="0.1524" layer="91"/>
<wire x1="40.64" y1="63.5" x2="68.58" y2="63.5" width="0.1524" layer="91"/>
<pinref part="N4" gate="G$1" pin="P$2"/>
<wire x1="68.58" y1="63.5" x2="71.12" y2="63.5" width="0.1524" layer="91"/>
<pinref part="N3" gate="G$1" pin="P$2"/>
<wire x1="68.58" y1="63.5" x2="68.58" y2="48.26" width="0.1524" layer="91"/>
<wire x1="68.58" y1="48.26" x2="71.12" y2="48.26" width="0.1524" layer="91"/>
<junction x="68.58" y="63.5"/>
<pinref part="N2" gate="G$1" pin="P$2"/>
<wire x1="68.58" y1="48.26" x2="68.58" y2="33.02" width="0.1524" layer="91"/>
<wire x1="68.58" y1="33.02" x2="71.12" y2="33.02" width="0.1524" layer="91"/>
<junction x="68.58" y="48.26"/>
<pinref part="N1" gate="G$1" pin="P$2"/>
<wire x1="68.58" y1="33.02" x2="68.58" y2="17.78" width="0.1524" layer="91"/>
<wire x1="68.58" y1="17.78" x2="71.12" y2="17.78" width="0.1524" layer="91"/>
<junction x="68.58" y="33.02"/>
</segment>
</net>
<net name="GND" class="0">
<segment>
<pinref part="R4" gate="G$1" pin="P$2"/>
<wire x1="63.5" y1="55.88" x2="66.04" y2="55.88" width="0.1524" layer="91"/>
<wire x1="66.04" y1="55.88" x2="66.04" y2="50.8" width="0.1524" layer="91"/>
<wire x1="66.04" y1="50.8" x2="66.04" y2="40.64" width="0.1524" layer="91"/>
<wire x1="66.04" y1="40.64" x2="66.04" y2="35.56" width="0.1524" layer="91"/>
<wire x1="66.04" y1="35.56" x2="66.04" y2="25.4" width="0.1524" layer="91"/>
<wire x1="66.04" y1="25.4" x2="66.04" y2="20.32" width="0.1524" layer="91"/>
<wire x1="66.04" y1="20.32" x2="66.04" y2="10.16" width="0.1524" layer="91"/>
<wire x1="66.04" y1="10.16" x2="66.04" y2="5.08" width="0.1524" layer="91"/>
<wire x1="66.04" y1="5.08" x2="66.04" y2="0" width="0.1524" layer="91"/>
<wire x1="66.04" y1="0" x2="38.1" y2="0" width="0.1524" layer="91"/>
<pinref part="U$1" gate="G$1" pin="GND"/>
<wire x1="38.1" y1="0" x2="38.1" y2="17.78" width="0.1524" layer="91"/>
<wire x1="38.1" y1="17.78" x2="35.56" y2="17.78" width="0.1524" layer="91"/>
<pinref part="C4" gate="G$1" pin="P$2"/>
<wire x1="60.96" y1="50.8" x2="66.04" y2="50.8" width="0.1524" layer="91"/>
<junction x="66.04" y="50.8"/>
<pinref part="R3" gate="G$1" pin="P$2"/>
<wire x1="63.5" y1="40.64" x2="66.04" y2="40.64" width="0.1524" layer="91"/>
<junction x="66.04" y="40.64"/>
<pinref part="C3" gate="G$1" pin="P$2"/>
<wire x1="60.96" y1="35.56" x2="66.04" y2="35.56" width="0.1524" layer="91"/>
<junction x="66.04" y="35.56"/>
<pinref part="R2" gate="G$1" pin="P$2"/>
<wire x1="63.5" y1="25.4" x2="66.04" y2="25.4" width="0.1524" layer="91"/>
<junction x="66.04" y="25.4"/>
<pinref part="C2" gate="G$1" pin="P$2"/>
<wire x1="60.96" y1="20.32" x2="66.04" y2="20.32" width="0.1524" layer="91"/>
<junction x="66.04" y="20.32"/>
<pinref part="R1" gate="G$1" pin="P$2"/>
<wire x1="63.5" y1="10.16" x2="66.04" y2="10.16" width="0.1524" layer="91"/>
<junction x="66.04" y="10.16"/>
<pinref part="C1" gate="G$1" pin="P$2"/>
<wire x1="60.96" y1="5.08" x2="66.04" y2="5.08" width="0.1524" layer="91"/>
<junction x="66.04" y="5.08"/>
</segment>
</net>
<net name="N$3" class="0">
<segment>
<pinref part="N4" gate="G$1" pin="P$1"/>
<wire x1="71.12" y1="60.96" x2="50.8" y2="60.96" width="0.1524" layer="91"/>
<pinref part="R4" gate="G$1" pin="P$1"/>
<wire x1="50.8" y1="60.96" x2="50.8" y2="55.88" width="0.1524" layer="91"/>
<wire x1="50.8" y1="55.88" x2="53.34" y2="55.88" width="0.1524" layer="91"/>
<pinref part="C4" gate="G$1" pin="P$1"/>
<wire x1="50.8" y1="55.88" x2="50.8" y2="50.8" width="0.1524" layer="91"/>
<wire x1="50.8" y1="50.8" x2="53.34" y2="50.8" width="0.1524" layer="91"/>
<junction x="50.8" y="55.88"/>
<junction x="50.8" y="50.8"/>
<pinref part="U$1" gate="G$1" pin="P04"/>
<wire x1="43.18" y1="12.7" x2="35.56" y2="12.7" width="0.1524" layer="91"/>
<wire x1="43.18" y1="12.7" x2="43.18" y2="50.8" width="0.1524" layer="91"/>
<wire x1="43.18" y1="50.8" x2="50.8" y2="50.8" width="0.1524" layer="91"/>
</segment>
</net>
<net name="N$4" class="0">
<segment>
<pinref part="U$1" gate="G$1" pin="P03"/>
<wire x1="35.56" y1="10.16" x2="45.72" y2="10.16" width="0.1524" layer="91"/>
<pinref part="R3" gate="G$1" pin="P$1"/>
<wire x1="50.8" y1="35.56" x2="50.8" y2="40.64" width="0.1524" layer="91"/>
<wire x1="50.8" y1="40.64" x2="53.34" y2="40.64" width="0.1524" layer="91"/>
<pinref part="C3" gate="G$1" pin="P$1"/>
<wire x1="53.34" y1="35.56" x2="50.8" y2="35.56" width="0.1524" layer="91"/>
<junction x="50.8" y="35.56"/>
<wire x1="50.8" y1="40.64" x2="50.8" y2="45.72" width="0.1524" layer="91"/>
<wire x1="50.8" y1="45.72" x2="71.12" y2="45.72" width="0.1524" layer="91"/>
<junction x="50.8" y="40.64"/>
<pinref part="N3" gate="G$1" pin="P$1"/>
<wire x1="45.72" y1="10.16" x2="45.72" y2="35.56" width="0.1524" layer="91"/>
<wire x1="45.72" y1="35.56" x2="50.8" y2="35.56" width="0.1524" layer="91"/>
</segment>
</net>
<net name="N$5" class="0">
<segment>
<pinref part="N2" gate="G$1" pin="P$1"/>
<wire x1="71.12" y1="30.48" x2="50.8" y2="30.48" width="0.1524" layer="91"/>
<pinref part="U$1" gate="G$1" pin="P01"/>
<wire x1="48.26" y1="5.08" x2="35.56" y2="5.08" width="0.1524" layer="91"/>
<pinref part="C2" gate="G$1" pin="P$1"/>
<wire x1="53.34" y1="20.32" x2="50.8" y2="20.32" width="0.1524" layer="91"/>
<wire x1="50.8" y1="20.32" x2="50.8" y2="25.4" width="0.1524" layer="91"/>
<pinref part="R2" gate="G$1" pin="P$1"/>
<wire x1="50.8" y1="25.4" x2="50.8" y2="30.48" width="0.1524" layer="91"/>
<wire x1="53.34" y1="25.4" x2="50.8" y2="25.4" width="0.1524" layer="91"/>
<junction x="50.8" y="25.4"/>
<junction x="50.8" y="20.32"/>
<wire x1="48.26" y1="5.08" x2="48.26" y2="20.32" width="0.1524" layer="91"/>
<wire x1="48.26" y1="20.32" x2="50.8" y2="20.32" width="0.1524" layer="91"/>
</segment>
</net>
<net name="N$6" class="0">
<segment>
<pinref part="U$1" gate="G$1" pin="P00"/>
<wire x1="35.56" y1="2.54" x2="50.8" y2="2.54" width="0.1524" layer="91"/>
<pinref part="N1" gate="G$1" pin="P$1"/>
<wire x1="50.8" y1="15.24" x2="71.12" y2="15.24" width="0.1524" layer="91"/>
<pinref part="C1" gate="G$1" pin="P$1"/>
<wire x1="53.34" y1="5.08" x2="50.8" y2="5.08" width="0.1524" layer="91"/>
<wire x1="50.8" y1="5.08" x2="50.8" y2="10.16" width="0.1524" layer="91"/>
<pinref part="R1" gate="G$1" pin="P$1"/>
<wire x1="50.8" y1="10.16" x2="50.8" y2="15.24" width="0.1524" layer="91"/>
<wire x1="53.34" y1="10.16" x2="50.8" y2="10.16" width="0.1524" layer="91"/>
<junction x="50.8" y="10.16"/>
<wire x1="50.8" y1="2.54" x2="50.8" y2="5.08" width="0.1524" layer="91"/>
<junction x="50.8" y="5.08"/>
</segment>
</net>
</nets>
</sheet>
</sheets>
</schematic>
</drawing>
</eagle>
