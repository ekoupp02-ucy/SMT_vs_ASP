%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t4,a0).
ptarc(p2,t0,a0).
ptarc(p2,t3,a1).
ptarcb(p2,t3,a0,a2).
ptarc(p3,t1,a4).
ptarc(p4,t6,a1).
ptarcb(p4,t6,a0,a2).
ptarcb(p5,t2,a0,a1).
ptarc(p5,t9,a1).
ptarc(p6,t7,a0).
ptarc(p7,t8,a1).
ptarcb(p8,t5,a0,a2).
ptarc(p9,t10,a0).
tparc(t0,p6,a0).
tparc(t1,p2,a4).
tparcb(t2,p2,a0,a1).
tparcb(t3,p1,a0,a2).
tparcb(t3,p1,a0,a1).
tparc(t4,p9,a0).
tparcb(t5,p1,a0,a2).
tparc(t6,p7,a1).
tparcb(t6,p7,a0,a2).
tparc(t7,p4,a0).
tparc(t8,p5,a1).
tparc(t9,p6,a1).
tparc(t10,p3,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a3,0).
holds(p0,a5,0).
holds(p2,a1,0).
holds(p3,a4,0).
holdsbonds(p2,a0,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
