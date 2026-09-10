%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a5).
ptarc(p2,t3,a13).
ptarc(p3,t1,a6).
ptarc(p3,t4,a5).
ptarc(p4,t0,a9).
ptarc(p4,t0,a2).
ptarc(p6,t6,a13).
ptarc(p7,t5,a6).
ptarc(p8,t7,a13).
ptarcb(p8,t7,a2,a6).
ptarc(p9,t8,a5).
tparc(t0,p5,a9).
tparc(t0,p8,a2).
tparc(t1,p9,a6).
tparc(t2,p3,a5).
tparc(t3,p6,a13).
tparc(t4,p9,a5).
tparc(t5,p4,a6).
tparc(t6,p7,a13).
tparc(t7,p1,a13).
tparcb(t7,p1,a2,a6).
tparc(t8,p2,a5).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a10,0).
holds(p0,a11,0).
holds(p0,a12,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p2,a13,0).
holds(p4,a9,0).
holdsbonds(p8,a2,a6,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
