%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t5,a1).
ptarc(p2,t3,a0).
ptarc(p2,t8,a2).
ptarc(p3,t0,a2).
ptarc(p4,t4,a2).
ptarc(p5,t7,a1).
ptarc(p6,t6,a2).
ptarc(p7,t1,a2).
ptarcb(p7,t1,a3,a4).
ptarc(p8,t2,a2).
ptarc(p9,t9,a2).
tparc(t0,p9,a2).
tparc(t1,p4,a2).
tparcb(t1,p4,a3,a4).
tparc(t2,p1,a2).
tparc(t3,p3,a0).
tparc(t4,p6,a2).
tparc(t5,p5,a1).
tparc(t6,p2,a2).
tparc(t7,p7,a1).
tparc(t8,p8,a2).
tparc(t9,p1,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a5,0).
holds(p2,a0,0).
holds(p2,a2,0).
holdsbonds(p7,a3,a4,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
