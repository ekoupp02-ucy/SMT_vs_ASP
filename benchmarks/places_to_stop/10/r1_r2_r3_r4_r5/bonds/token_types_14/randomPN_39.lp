%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a13).
ptarc(p3,t0,a10).
ptarc(p3,t0,a1).
ptarc(p4,t5,a13).
ptarc(p6,t3,a5).
ptarc(p7,t4,a5).
ptarc(p8,t0,a7).
ptarc(p8,t0,a5).
ptarc(p9,t1,a7).
ptarcb(p9,t1,a10,a5).
tparc(t0,p1,a7).
tparc(t0,p5,a10).
tparc(t0,p6,a5).
tparc(t0,p6,a1).
tparc(t1,p8,a7).
tparcb(t1,p3,a10,a5).
tparc(t2,p4,a13).
tparc(t3,p7,a5).
tparc(t4,p2,a5).
tparc(t5,p9,a13).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a11,0).
holds(p0,a12,0).
holds(p0,a13,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a6,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p3,a1,0).
holds(p8,a7,0).
holdsbonds(p9,a10,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
