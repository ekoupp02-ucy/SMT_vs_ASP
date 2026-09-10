%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t6,a1).
ptarc(p2,t0,a6).
ptarc(p3,t3,a8).
ptarc(p4,t2,a1).
ptarc(p5,t7,a8).
ptarc(p6,t5,a6).
ptarc(p7,t1,a8).
ptarc(p8,t4,a6).
ptarc(p9,t8,a8).
ptarcb(p9,t8,a1,a3).
tparc(t0,p1,a6).
tparc(t1,p9,a8).
tparc(t2,p2,a1).
tparc(t3,p5,a8).
tparc(t4,p4,a6).
tparc(t5,p3,a6).
tparc(t6,p7,a1).
tparc(t7,p8,a8).
tparc(t8,p6,a8).
tparcb(t8,p6,a1,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a10,0).
holds(p0,a11,0).
holds(p0,a2,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a7,0).
holds(p0,a9,0).
holds(p2,a6,0).
holds(p3,a8,0).
holdsbonds(p9,a1,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
