%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a1).
ptarc(p2,t0,a2).
ptarc(p3,t6,a1).
ptarc(p4,t3,a3).
ptarc(p5,t4,a2).
ptarc(p6,t5,a0).
ptarcb(p6,t5,a2,a7).
ptarc(p7,t2,a0).
ptarc(p8,t8,a0).
ptarc(p9,t7,a1).
tparc(t0,p5,a2).
tparc(t1,p3,a1).
tparc(t2,p8,a0).
tparc(t3,p1,a3).
tparc(t4,p4,a2).
tparc(t5,p2,a0).
tparcb(t5,p2,a2,a7).
tparc(t6,p7,a1).
tparc(t7,p6,a1).
tparc(t8,p9,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p4,a3,0).
holds(p6,a0,0).
holdsbonds(p6,a2,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
