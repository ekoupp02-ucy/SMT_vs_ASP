%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarcb(p0,t1,a0,a1).
ptarcb(p0,t2,a0,a1).
ptarcb(p0,t8,a0,a1).
ptarc(p0,t9,a1).
ptarcb(p2,t3,a0,a1).
ptarcb(p4,t5,a0,a1).
ptarc(p4,t10,a1).
ptarc(p5,t6,a1).
ptarc(p6,t0,a1).
ptarc(p7,t7,a1).
ptarc(p9,t4,a0).
ptarc(p9,t4,a1).
tparc(t0,p5,a1).
tparcb(t1,p8,a0,a1).
tparcb(t2,p1,a0,a1).
tparcb(t3,p4,a0,a1).
tparc(t4,p1,a1).
tparc(t4,p8,a0).
tparcb(t5,p8,a0,a1).
tparc(t6,p2,a1).
tparc(t7,p6,a1).
tparcb(t8,p3,a0,a1).
tparc(t9,p7,a1).
tparc(t10,p9,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holdsbonds(p0,a0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
