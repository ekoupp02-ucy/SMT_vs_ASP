%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a7).
ptarc(p4,t0,a8).
ptarc(p4,t0,a10).
ptarc(p4,t0,a12).
ptarc(p4,t0,a1).
ptarc(p5,t1,a11).
ptarc(p6,t3,a10).
ptarc(p7,t4,a1).
ptarc(p8,t5,a7).
ptarc(p9,t6,a10).
ptarcb(p9,t6,a6,a8).
tparc(t0,p6,a10).
tparc(t0,p7,a1).
tparc(t0,p7,a12).
tparc(t0,p9,a8).
tparc(t1,p4,a11).
tparc(t2,p8,a7).
tparc(t3,p1,a10).
tparc(t4,p3,a1).
tparc(t5,p5,a7).
tparc(t6,p2,a10).
tparcb(t6,p2,a6,a8).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a13,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a7,0).
holds(p0,a9,0).
holds(p4,a1,0).
holds(p4,a10,0).
holds(p4,a12,0).
holds(p5,a11,0).
holdsbonds(p9,a6,a8,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
