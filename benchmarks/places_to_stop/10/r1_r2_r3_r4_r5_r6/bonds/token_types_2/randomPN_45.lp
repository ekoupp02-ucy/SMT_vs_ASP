%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a0).
ptarc(p0,t1,a1).
ptarcb(p0,t5,a0,a1).
ptarcb(p0,t6,a0,a1).
ptarc(p0,t8,a1).
ptarc(p2,t2,a0).
ptarcb(p4,t3,a0,a1).
ptarcb(p6,t4,a0,a1).
ptarc(p7,t7,a0).
ptarcb(p8,t0,a0,a1).
ptarc(p9,t9,a1).
tparcb(t0,p1,a0,a1).
tparc(t1,p1,a1).
tparc(t1,p1,a0).
tparc(t2,p2,a0).
tparcb(t3,p5,a0,a1).
tparcb(t4,p7,a0,a1).
tparcb(t5,p2,a0,a1).
tparcb(t6,p1,a0,a1).
tparc(t7,p3,a0).
tparc(t8,p9,a1).
tparc(t9,p8,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holdsbonds(p0,a0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
