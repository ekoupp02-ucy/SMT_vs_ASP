%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t4,a9).
ptarc(p2,t6,a7).
ptarc(p3,t2,a0).
ptarc(p3,t9,a1).
ptarc(p4,t3,a7).
ptarc(p5,t5,a9).
ptarc(p6,t0,a11).
ptarc(p6,t0,a1).
ptarcb(p6,t0,a6,a7).
ptarc(p7,t7,a1).
ptarc(p8,t8,a7).
ptarc(p9,t1,a7).
tparc(t0,p7,a11).
tparc(t0,p7,a1).
tparcb(t0,p7,a6,a7).
tparc(t1,p4,a7).
tparc(t2,p2,a0).
tparc(t3,p2,a7).
tparc(t4,p5,a9).
tparc(t5,p6,a9).
tparc(t6,p2,a7).
tparc(t7,p3,a1).
tparc(t8,p1,a7).
tparc(t9,p9,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a10,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p3,a0,0).
holds(p3,a1,0).
holds(p6,a11,0).
holdsbonds(p6,a6,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
