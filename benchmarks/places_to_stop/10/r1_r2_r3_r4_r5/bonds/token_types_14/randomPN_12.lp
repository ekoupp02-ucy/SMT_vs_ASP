%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t3,a10).
ptarcb(p0,t3,a1,a12).
ptarc(p2,t4,a4).
ptarc(p3,t0,a4).
ptarc(p3,t8,a2).
ptarc(p4,t2,a11).
ptarc(p5,t1,a6).
ptarc(p6,t5,a1).
ptarc(p7,t6,a6).
ptarc(p8,t7,a11).
ptarc(p9,t9,a11).
tparc(t0,p2,a4).
tparc(t1,p7,a6).
tparc(t2,p9,a11).
tparc(t3,p6,a10).
tparcb(t3,p6,a1,a12).
tparc(t4,p5,a4).
tparc(t5,p4,a1).
tparc(t6,p1,a6).
tparc(t7,p2,a11).
tparc(t8,p8,a2).
tparc(t9,p3,a11).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a10,0).
holds(p0,a13,0).
holds(p0,a3,0).
holds(p0,a5,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p2,a4,0).
holds(p3,a2,0).
holds(p4,a11,0).
holds(p5,a6,0).
holdsbonds(p0,a1,a12,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
