%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t4,a7).
ptarc(p0,t8,a0).
ptarcb(p2,t1,a0,a5).
ptarc(p2,t3,a1).
ptarc(p4,t0,a4).
ptarc(p5,t5,a5).
ptarc(p6,t9,a5).
ptarc(p7,t6,a5).
ptarc(p8,t7,a7).
ptarc(p9,t2,a1).
tparc(t0,p2,a4).
tparcb(t1,p1,a0,a5).
tparc(t2,p2,a1).
tparc(t3,p2,a1).
tparc(t4,p4,a7).
tparc(t5,p3,a5).
tparc(t6,p6,a5).
tparc(t7,p7,a7).
tparc(t8,p8,a0).
tparc(t9,p9,a5).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p2,a1,0).
holds(p4,a4,0).
holdsbonds(p2,a0,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
