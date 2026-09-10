%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a0).
ptarc(p2,t0,a2).
ptarc(p2,t0,a13).
ptarc(p2,t0,a3).
ptarc(p2,t0,a10).
ptarc(p3,t2,a2).
ptarc(p5,t3,a2).
ptarc(p6,t4,a0).
ptarc(p7,t5,a2).
ptarcb(p9,t6,a2,a3).
tparc(t0,p4,a13).
tparc(t0,p8,a3).
tparc(t0,p9,a2).
tparc(t0,p9,a10).
tparc(t1,p6,a0).
tparc(t2,p2,a2).
tparc(t3,p7,a2).
tparc(t4,p3,a0).
tparc(t5,p1,a2).
tparcb(t6,p5,a2,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a11,0).
holds(p0,a12,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p2,a10,0).
holds(p2,a13,0).
holdsbonds(p9,a2,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
