%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a5).
ptarc(p2,t8,a5).
ptarc(p3,t4,a13).
ptarcb(p3,t4,a10,a9).
ptarc(p4,t5,a11).
ptarc(p5,t0,a2).
ptarc(p6,t3,a9).
ptarc(p7,t6,a7).
ptarc(p8,t7,a5).
ptarc(p9,t2,a7).
tparc(t0,p1,a2).
tparc(t1,p8,a5).
tparc(t2,p7,a7).
tparc(t3,p3,a9).
tparc(t4,p5,a13).
tparcb(t4,p5,a10,a9).
tparc(t5,p6,a11).
tparc(t6,p4,a7).
tparc(t7,p2,a5).
tparc(t8,p9,a5).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a12,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a8,0).
holds(p3,a13,0).
holds(p4,a11,0).
holds(p5,a2,0).
holds(p7,a7,0).
holdsbonds(p3,a10,a9,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
