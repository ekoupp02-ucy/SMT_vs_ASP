%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t5,a2).
ptarc(p2,t2,a13).
ptarc(p3,t7,a13).
ptarc(p4,t3,a8).
ptarc(p5,t4,a8).
ptarc(p6,t1,a8).
ptarcb(p6,t1,a5,a8).
ptarc(p7,t6,a8).
ptarc(p8,t0,a11).
ptarc(p9,t8,a8).
tparc(t0,p1,a11).
tparc(t1,p4,a8).
tparcb(t1,p4,a5,a8).
tparc(t2,p3,a13).
tparc(t3,p5,a8).
tparc(t4,p7,a8).
tparc(t5,p6,a2).
tparc(t6,p9,a8).
tparc(t7,p8,a13).
tparc(t8,p2,a8).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a10,0).
holds(p0,a12,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a9,0).
holds(p2,a13,0).
holds(p8,a11,0).
holdsbonds(p6,a5,a8,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
