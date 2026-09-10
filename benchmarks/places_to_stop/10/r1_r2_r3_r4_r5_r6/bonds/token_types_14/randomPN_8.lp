%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a3).
ptarc(p0,t1,a0).
ptarc(p0,t1,a4).
ptarc(p2,t2,a0).
ptarc(p2,t7,a3).
ptarc(p3,t5,a1).
ptarcb(p4,t3,a0,a3).
ptarc(p5,t0,a9).
ptarc(p5,t0,a0).
ptarc(p6,t6,a0).
ptarc(p8,t4,a13).
tparc(t0,p1,a9).
tparc(t0,p9,a0).
tparc(t1,p4,a3).
tparc(t1,p7,a0).
tparc(t1,p7,a4).
tparc(t2,p6,a0).
tparcb(t3,p2,a0,a3).
tparc(t4,p2,a13).
tparc(t5,p5,a1).
tparc(t6,p3,a0).
tparc(t7,p8,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a10,0).
holds(p0,a11,0).
holds(p0,a12,0).
holds(p0,a2,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p3,a1,0).
holds(p5,a9,0).
holds(p8,a13,0).
holdsbonds(p4,a0,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
