%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t5,a8).
ptarc(p0,t6,a6).
ptarcb(p2,t1,a4,a9).
ptarc(p4,t2,a7).
ptarc(p4,t2,a0).
ptarc(p4,t2,a11).
ptarc(p4,t2,a1).
ptarc(p5,t7,a10).
ptarc(p6,t0,a10).
ptarc(p7,t4,a10).
ptarc(p9,t3,a1).
tparc(t0,p5,a10).
tparcb(t1,p3,a4,a9).
tparcb(t2,p1,a1,a11).
tparc(t2,p8,a0).
tparc(t2,p8,a7).
tparc(t3,p2,a1).
tparc(t4,p6,a10).
tparc(t5,p6,a8).
tparc(t6,p7,a6).
tparc(t7,p9,a10).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a8,0).
holds(p4,a0,0).
holds(p4,a1,0).
holds(p4,a11,0).
holds(p4,a7,0).
holds(p5,a10,0).
holdsbonds(p2,a4,a9,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
