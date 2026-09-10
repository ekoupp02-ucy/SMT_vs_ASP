%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a7).
ptarc(p2,t5,a2).
ptarc(p2,t9,a11).
ptarc(p3,t0,a1).
ptarc(p4,t6,a1).
ptarc(p5,t7,a11).
ptarc(p6,t4,a1).
ptarc(p7,t3,a1).
ptarc(p8,t8,a2).
ptarc(p9,t1,a11).
ptarcb(p9,t1,a1,a9).
tparc(t0,p8,a1).
tparc(t1,p5,a11).
tparcb(t1,p5,a1,a9).
tparc(t2,p3,a7).
tparc(t3,p6,a1).
tparc(t4,p4,a1).
tparc(t5,p8,a2).
tparc(t6,p4,a1).
tparc(t7,p7,a11).
tparc(t8,p2,a2).
tparc(t9,p9,a11).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a10,0).
holds(p0,a12,0).
holds(p0,a13,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p2,a11,0).
holds(p2,a2,0).
holdsbonds(p9,a1,a9,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
