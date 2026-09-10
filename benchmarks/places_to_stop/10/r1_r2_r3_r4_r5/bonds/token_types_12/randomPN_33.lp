%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a10).
ptarc(p2,t2,a4).
ptarc(p3,t3,a4).
ptarc(p4,t0,a3).
ptarc(p4,t0,a10).
ptarcb(p4,t0,a0,a1).
ptarc(p5,t4,a10).
ptarc(p6,t6,a3).
ptarcb(p7,t5,a10,a11).
ptarc(p9,t7,a3).
tparcb(t0,p7,a0,a1).
tparcb(t0,p7,a1,a10).
tparc(t0,p9,a3).
tparc(t1,p5,a10).
tparc(t2,p3,a4).
tparc(t3,p4,a4).
tparc(t4,p2,a10).
tparcb(t5,p1,a10,a11).
tparc(t6,p8,a3).
tparc(t7,p6,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a2,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p2,a4,0).
holds(p4,a3,0).
holdsbonds(p4,a0,a1,0).
holdsbonds(p7,a10,a11,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
