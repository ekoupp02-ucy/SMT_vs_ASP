%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t3,a1).
ptarc(p2,t4,a3).
ptarc(p3,t8,a5).
ptarc(p4,t2,a2).
ptarcb(p4,t2,a3,a5).
ptarc(p4,t6,a1).
ptarc(p5,t0,a2).
ptarc(p6,t5,a2).
ptarc(p7,t7,a3).
ptarc(p8,t1,a2).
ptarc(p9,t9,a3).
tparc(t0,p1,a2).
tparc(t1,p6,a2).
tparc(t2,p3,a2).
tparcb(t2,p3,a3,a5).
tparc(t3,p4,a1).
tparc(t4,p9,a3).
tparc(t5,p2,a2).
tparc(t6,p3,a1).
tparc(t7,p5,a3).
tparc(t8,p8,a5).
tparc(t9,p7,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a4,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p4,a2,0).
holdsbonds(p4,a3,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
