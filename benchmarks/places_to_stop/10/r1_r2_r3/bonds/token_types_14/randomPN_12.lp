%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t3,a13).
ptarc(p2,t2,a7).
ptarc(p3,t6,a5).
ptarc(p4,t7,a13).
ptarc(p5,t4,a5).
ptarc(p6,t5,a7).
ptarc(p7,t8,a5).
ptarc(p8,t1,a7).
ptarcb(p8,t1,a11,a7).
ptarc(p9,t0,a3).
tparc(t0,p1,a3).
tparc(t1,p2,a7).
tparcb(t1,p2,a11,a7).
tparc(t2,p6,a7).
tparc(t3,p4,a13).
tparc(t4,p3,a5).
tparc(t5,p5,a7).
tparc(t6,p7,a5).
tparc(t7,p8,a13).
tparc(t8,p9,a5).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a10,0).
holds(p0,a12,0).
holds(p0,a13,0).
holds(p0,a2,0).
holds(p0,a4,0).
holds(p0,a6,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p3,a5,0).
holds(p9,a3,0).
holdsbonds(p8,a11,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
