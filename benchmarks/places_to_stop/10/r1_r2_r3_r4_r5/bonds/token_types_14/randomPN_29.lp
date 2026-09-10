%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t3,a13).
ptarc(p3,t2,a10).
ptarc(p4,t4,a0).
ptarc(p5,t1,a2).
ptarcb(p5,t1,a10,a5).
ptarc(p6,t7,a0).
ptarc(p7,t5,a10).
ptarc(p8,t6,a13).
ptarc(p9,t0,a13).
ptarc(p9,t0,a0).
ptarc(p9,t0,a12).
tparc(t0,p2,a13).
tparcb(t0,p1,a0,a12).
tparc(t1,p3,a2).
tparcb(t1,p3,a10,a5).
tparc(t2,p7,a10).
tparc(t3,p8,a13).
tparc(t4,p6,a0).
tparc(t5,p4,a10).
tparc(t6,p5,a13).
tparc(t7,p9,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a11,0).
holds(p0,a13,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p4,a0,0).
holds(p5,a2,0).
holds(p9,a12,0).
holdsbonds(p5,a10,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
