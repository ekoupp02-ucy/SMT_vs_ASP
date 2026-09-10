%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a3).
ptarcb(p0,t1,a1,a12).
ptarc(p2,t4,a10).
ptarc(p3,t4,a8).
ptarc(p4,t0,a11).
ptarc(p5,t3,a11).
ptarc(p6,t2,a10).
ptarc(p7,t5,a1).
ptarc(p8,t6,a12).
ptarc(p9,t7,a10).
tparc(t0,p1,a11).
tparcb(t1,p7,a1,a12).
tparcb(t1,p7,a1,a3).
tparc(t2,p9,a10).
tparc(t3,p3,a11).
tparc(t4,p6,a10).
tparc(t4,p6,a8).
tparc(t5,p5,a1).
tparc(t6,p2,a12).
tparc(t7,p4,a10).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a13,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a9,0).
holds(p2,a10,0).
holds(p3,a8,0).
holds(p4,a11,0).
holdsbonds(p0,a1,a12,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
