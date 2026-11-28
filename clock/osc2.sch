v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -100 -120 -100 -110 {lab=nb}
N -100 -80 -40 -80 {lab=0}
N -100 -40 -80 -40 {lab=0}
N -100 -50 -100 -40 {lab=0}
N -150 -80 -140 -80 {lab=nb}
N -120 -10 -100 -10 {lab=pb}
N -100 -10 -100 -0 {lab=pb}
N -100 60 -100 70 {lab=0}
N -100 30 -40 30 {lab=0}
N -150 30 -140 30 {lab=nb}
N 110 -120 110 -110 {lab=gs}
N 110 -80 170 -80 {lab=0}
N 110 -50 110 -40 {lab=0}
N 110 -40 130 -40 {lab=0}
N 60 -80 70 -80 {lab=nb}
N 90 -20 110 -20 {lab=out}
N 110 -20 110 -10 {lab=out}
N 110 20 170 20 {lab=0}
N 110 50 110 60 {lab=0}
N 60 20 70 20 {lab=sout}
N -310 -50 -310 -30 {lab=pb}
N -310 -30 -300 -30 {lab=pb}
N -360 -80 -350 -80 {lab=pb}
N -310 -120 -310 -110 {lab=vdd}
N -270 -80 -250 -80 {lab=vdd}
N -300 -80 -270 -80 {lab=vdd}
N -310 -80 -300 -80 {lab=vdd}
N -330 -20 -310 -20 {lab=vdd}
N -310 -20 -310 -0 {lab=vdd}
N -310 30 -250 30 {lab=vdd}
N -310 60 -310 70 {lab=vs}
N -360 30 -350 30 {lab=pb}
N -100 -210 -100 -200 {lab=out}
N -100 -240 -40 -240 {lab=vdd}
N -150 -240 -140 -240 {lab=sout}
N -100 -280 -100 -270 {lab=vdd}
N -320 230 -310 230 {lab=vs}
N -310 230 -310 240 {lab=vs}
N -360 270 -350 270 {lab=cap}
N -310 300 -310 310 {lab=mp}
N -310 270 -250 270 {lab=vdd}
N -100 270 -40 270 {lab=vdd}
N 110 270 170 270 {lab=vdd}
N 100 230 110 230 {lab=mp}
N 110 230 110 240 {lab=mp}
N 110 300 110 310 {lab=0}
N 60 270 70 270 {lab=sout}
N -110 230 -100 230 {lab=mp}
N -100 230 -100 240 {lab=mp}
N -100 300 -100 310 {lab=sout}
N -150 270 -140 270 {lab=cap}
N -330 110 -310 110 {lab=mn}
N -310 110 -310 130 {lab=mn}
N -370 160 -350 160 {lab=cap}
N -310 190 -310 200 {lab=gs}
N -310 200 -300 200 {lab=gs}
N -310 160 -250 160 {lab=0}
N -120 110 -100 110 {lab=sout}
N -100 110 -100 130 {lab=sout}
N -150 160 -140 160 {lab=cap}
N -100 190 -100 200 {lab=mn}
N -100 200 -90 200 {lab=mn}
N -100 160 -40 160 {lab=0}
N 90 110 110 110 {lab=vdd}
N 110 110 110 130 {lab=vdd}
N 110 190 110 200 {lab=mn}
N 110 200 120 200 {lab=mn}
N 110 160 170 160 {lab=0}
N 60 160 70 160 {lab=sout}
N -280 -280 -280 -270 {lab=cap}
N -280 -210 -280 -200 {lab=0}
C {sky130_fd_pr/nfet_01v8.sym} -120 -80 0 0 {name=NB
W=1
L=2
nf=1 
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/nfet_01v8.sym} 90 -80 0 0 {name=NF
W=1
L=2
nf=1 
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/nfet_01v8.sym} -120 30 0 0 {name=NM
W=1
L=2
nf=1 
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/nfet_01v8.sym} 90 20 0 0 {name=NO
W=1
L=0.5
nf=1 
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {lab_pin.sym} -150 -80 0 0 {name=p1 sig_type=std_logic lab=nb}
C {lab_pin.sym} -150 30 0 0 {name=p2 sig_type=std_logic lab=nb}
C {lab_pin.sym} 60 20 0 0 {name=p3 sig_type=std_logic lab=sout}
C {lab_pin.sym} 60 -80 0 0 {name=p4 sig_type=std_logic lab=nb}
C {lab_pin.sym} -100 -120 1 0 {name=p5 sig_type=std_logic lab=nb}
C {lab_pin.sym} 110 -120 1 0 {name=p6 sig_type=std_logic lab=gs}
C {lab_pin.sym} -100 70 3 0 {name=p7 sig_type=std_logic lab=0}
C {lab_pin.sym} 110 60 3 0 {name=p8 sig_type=std_logic lab=0}
C {lab_pin.sym} -80 -40 2 0 {name=p9 sig_type=std_logic lab=0}
C {lab_pin.sym} -120 -10 0 0 {name=p10 sig_type=std_logic lab=pb}
C {lab_pin.sym} -40 -80 2 0 {name=p11 sig_type=std_logic lab=0}
C {lab_pin.sym} -40 30 2 0 {name=p12 sig_type=std_logic lab=0}
C {lab_pin.sym} 170 -80 2 0 {name=p13 sig_type=std_logic lab=0}
C {lab_pin.sym} 170 20 2 0 {name=p14 sig_type=std_logic lab=0}
C {lab_pin.sym} 130 -40 2 0 {name=p15 sig_type=std_logic lab=0}
C {lab_pin.sym} 90 -20 0 0 {name=p16 sig_type=std_logic lab=out}
C {sky130_fd_pr/pfet_01v8.sym} -330 -80 0 0 {name=PB
W=2
L=2
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/pfet_01v8.sym} -330 30 0 0 {name=PH
W=2
L=2
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/pfet_01v8.sym} -120 -240 0 0 {name=PO
W=2
L=0.5
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_01v8
spiceprefix=X
}
C {lab_pin.sym} -310 -120 1 0 {name=p17 sig_type=std_logic lab=vdd}
C {lab_pin.sym} -100 -280 1 0 {name=p18 sig_type=std_logic lab=vdd}
C {lab_pin.sym} -330 -20 0 0 {name=p19 sig_type=std_logic lab=vdd}
C {lab_pin.sym} -250 -80 2 0 {name=p20 sig_type=std_logic lab=vdd}
C {lab_pin.sym} -250 30 2 0 {name=p21 sig_type=std_logic lab=vdd}
C {lab_pin.sym} -310 70 3 0 {name=p22 sig_type=std_logic lab=vs}
C {lab_pin.sym} -360 30 0 0 {name=p23 sig_type=std_logic lab=pb}
C {lab_pin.sym} -360 -80 0 0 {name=p24 sig_type=std_logic lab=pb}
C {lab_pin.sym} -300 -30 2 0 {name=p25 sig_type=std_logic lab=pb}
C {lab_pin.sym} -100 -200 3 0 {name=p26 sig_type=std_logic lab=out}
C {lab_pin.sym} -40 -240 2 0 {name=p27 sig_type=std_logic lab=vdd}
C {lab_pin.sym} -150 -240 0 0 {name=p28 sig_type=std_logic lab=sout}
C {sky130_fd_pr/nfet_01v8.sym} -330 160 0 0 {name=N1
W=1
L=0.5
nf=1 
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/nfet_01v8.sym} -120 160 0 0 {name=N2
W=1
L=0.5
nf=1 
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/nfet_01v8.sym} 90 160 0 0 {name=N3
W=1
L=0.5
nf=1 
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/pfet_01v8.sym} -330 270 0 0 {name=P53
W=2
L=0.5
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/pfet_01v8.sym} -120 270 0 0 {name=P54
W=2
L=0.5
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/pfet_01v8.sym} 90 270 0 0 {name=P55
W=2
L=0.5
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_01v8
spiceprefix=X
}
C {lab_pin.sym} -370 160 0 0 {name=p29 sig_type=std_logic lab=cap}
C {lab_pin.sym} -150 160 0 0 {name=p30 sig_type=std_logic lab=cap}
C {lab_pin.sym} 60 160 0 0 {name=p31 sig_type=std_logic lab=sout}
C {lab_pin.sym} -360 270 0 0 {name=p32 sig_type=std_logic lab=cap}
C {lab_pin.sym} -150 270 0 0 {name=p33 sig_type=std_logic lab=cap}
C {lab_pin.sym} 60 270 0 0 {name=p34 sig_type=std_logic lab=sout}
C {lab_pin.sym} -250 160 2 0 {name=p35 sig_type=std_logic lab=0}
C {lab_pin.sym} -40 160 2 0 {name=p36 sig_type=std_logic lab=0}
C {lab_pin.sym} 170 160 2 0 {name=p37 sig_type=std_logic lab=0}
C {lab_pin.sym} 170 270 2 0 {name=p38 sig_type=std_logic lab=vdd}
C {lab_pin.sym} -40 270 2 0 {name=p39 sig_type=std_logic lab=vdd}
C {lab_pin.sym} -250 270 2 0 {name=p40 sig_type=std_logic lab=vdd}
C {lab_pin.sym} -330 110 0 0 {name=p41 sig_type=std_logic lab=mn}
C {lab_pin.sym} -120 110 0 0 {name=p42 sig_type=std_logic lab=sout}
C {lab_pin.sym} 90 110 0 0 {name=p43 sig_type=std_logic lab=vdd}
C {lab_pin.sym} -320 230 0 0 {name=p44 sig_type=std_logic lab=vs}
C {lab_pin.sym} -110 230 0 0 {name=p45 sig_type=std_logic lab=mp}
C {lab_pin.sym} 100 230 0 0 {name=p46 sig_type=std_logic lab=mp}
C {lab_pin.sym} -310 310 3 0 {name=p47 sig_type=std_logic lab=mp}
C {lab_pin.sym} -100 310 3 0 {name=p48 sig_type=std_logic lab=sout}
C {lab_pin.sym} 110 310 3 0 {name=p49 sig_type=std_logic lab=0}
C {lab_pin.sym} -300 200 2 0 {name=p50 sig_type=std_logic lab=gs}
C {lab_pin.sym} -90 200 2 0 {name=p51 sig_type=std_logic lab=mn}
C {lab_pin.sym} 120 200 2 0 {name=p52 sig_type=std_logic lab=mn}
C {capa.sym} -280 -240 0 0 {name=C1
m=1
value=1p
footprint=1206
device="ceramic capacitor"}
C {lab_pin.sym} -280 -280 1 0 {name=p56 sig_type=std_logic lab=cap}
C {lab_pin.sym} -280 -200 3 0 {name=p57 sig_type=std_logic lab=0}
