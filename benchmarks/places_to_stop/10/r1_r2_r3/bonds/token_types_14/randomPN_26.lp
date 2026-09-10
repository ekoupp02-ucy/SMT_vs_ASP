%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t0,a6).
ptarc(p2,t2,a9).
ptarc(p3,t4,a7).
ptarcb(p3,t4,a10,a13).
ptarc(p4,t3,a0).
ptarc(p5,t1,a0).
ptarc(p6,t5,a7).
ptarc(p7,t6,a9).
ptarc(p8,t7,a6).
ptarc(p9,t8,a9).
tparc(t0,p8,a6).
tparc(t1,p4,a0).
tparc(t2,p7,a9).
tparc(t3,p1,a0).
tparc(t4,p6,a7).
tparcb(t4,p6,a10,a13).
tparc(t5,p5,a7).
tparc(t6,p9,a9).
tparc(t7,p2,a6).
tparc(t8,p3,a9).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a11,0).
holds(p0,a12,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a8,0).
holds(p2,a9,0).
holds(p3,a7,0).
holds(p4,a0,0).
holdsbonds(p3,a10,a13,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
