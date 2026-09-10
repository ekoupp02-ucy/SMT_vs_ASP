%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a2).
ptarc(p2,t8,a2).
ptarc(p3,t2,a2).
ptarc(p4,t3,a3).
ptarc(p5,t4,a2).
ptarc(p6,t7,a5).
ptarc(p7,t6,a5).
ptarc(p8,t5,a5).
ptarc(p9,t0,a7).
ptarcb(p9,t0,a0,a5).
tparc(t0,p7,a7).
tparcb(t0,p7,a0,a5).
tparc(t1,p5,a2).
tparc(t2,p2,a2).
tparc(t3,p3,a3).
tparc(t4,p4,a2).
tparc(t5,p1,a5).
tparc(t6,p6,a5).
tparc(t7,p8,a5).
tparc(t8,p9,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a2,0).
holds(p0,a4,0).
holds(p0,a6,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p4,a3,0).
holds(p9,a7,0).
holdsbonds(p9,a0,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
