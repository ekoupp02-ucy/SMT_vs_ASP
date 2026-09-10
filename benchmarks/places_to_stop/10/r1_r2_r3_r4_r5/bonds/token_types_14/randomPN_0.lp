%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a6).
ptarcb(p0,t2,a10,a12).
ptarc(p0,t3,a13).
ptarc(p2,t5,a2).
ptarc(p3,t1,a13).
ptarc(p4,t4,a5).
ptarc(p5,t6,a2).
ptarc(p6,t0,a6).
ptarc(p7,t7,a5).
ptarc(p8,t8,a13).
ptarc(p9,t9,a5).
tparc(t0,p1,a6).
tparc(t1,p8,a13).
tparc(t2,p3,a6).
tparcb(t2,p3,a10,a12).
tparc(t3,p3,a13).
tparc(t4,p7,a5).
tparc(t5,p5,a2).
tparc(t6,p6,a2).
tparc(t7,p9,a5).
tparc(t8,p4,a13).
tparc(t9,p2,a5).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a11,0).
holds(p0,a13,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p2,a2,0).
holds(p4,a5,0).
holdsbonds(p0,a10,a12,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
