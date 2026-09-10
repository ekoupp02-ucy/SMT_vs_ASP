%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t3,a1).
ptarc(p0,t7,a9).
ptarc(p2,t10,a3).
ptarc(p3,t6,a4).
ptarc(p3,t8,a4).
ptarc(p4,t2,a3).
ptarc(p5,t9,a9).
ptarc(p6,t4,a11).
ptarc(p7,t5,a4).
ptarc(p8,t0,a11).
ptarcb(p9,t1,a2,a4).
tparc(t0,p6,a11).
tparcb(t1,p1,a2,a4).
tparc(t2,p2,a3).
tparc(t3,p5,a1).
tparc(t4,p4,a11).
tparc(t5,p3,a4).
tparc(t6,p3,a4).
tparc(t7,p5,a9).
tparc(t8,p3,a4).
tparc(t9,p8,a9).
tparc(t10,p9,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a10,0).
holds(p0,a12,0).
holds(p0,a13,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p2,a3,0).
holds(p6,a11,0).
holdsbonds(p9,a2,a4,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
