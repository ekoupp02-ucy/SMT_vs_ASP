%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t8,a1).
ptarc(p0,t10,a1).
ptarcb(p2,t6,a0,a1).
ptarcb(p3,t5,a0,a1).
ptarc(p3,t9,a1).
ptarcb(p4,t3,a0,a1).
ptarcb(p5,t0,a0,a1).
ptarcb(p5,t7,a0,a1).
ptarcb(p6,t4,a0,a1).
ptarc(p7,t1,a1).
ptarcb(p9,t2,a0,a1).
tparcb(t0,p1,a0,a1).
tparc(t1,p3,a1).
tparcb(t2,p2,a0,a1).
tparcb(t3,p5,a0,a1).
tparcb(t4,p5,a0,a1).
tparcb(t5,p2,a0,a1).
tparcb(t6,p9,a0,a1).
tparcb(t7,p6,a0,a1).
tparc(t8,p7,a1).
tparc(t9,p3,a1).
tparc(t10,p8,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holdsbonds(p2,a0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
