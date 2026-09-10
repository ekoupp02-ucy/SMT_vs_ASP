%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t7,a10).
ptarc(p2,t2,a7).
ptarcb(p2,t2,a6,a9).
ptarc(p3,t6,a6).
ptarc(p4,t3,a6).
ptarc(p5,t4,a6).
ptarc(p6,t5,a6).
ptarc(p7,t8,a6).
ptarc(p8,t1,a6).
ptarc(p9,t0,a3).
tparc(t0,p1,a3).
tparc(t1,p6,a6).
tparc(t2,p4,a7).
tparcb(t2,p4,a6,a9).
tparc(t3,p5,a6).
tparc(t4,p3,a6).
tparc(t5,p2,a6).
tparc(t6,p7,a6).
tparc(t7,p8,a10).
tparc(t8,p9,a6).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a10,0).
holds(p0,a11,0).
holds(p0,a12,0).
holds(p0,a13,0).
holds(p0,a2,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a8,0).
holds(p2,a7,0).
holds(p9,a3,0).
holdsbonds(p2,a6,a9,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
