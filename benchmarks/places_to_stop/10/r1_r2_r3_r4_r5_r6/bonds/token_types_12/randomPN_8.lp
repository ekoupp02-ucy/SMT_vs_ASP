%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a9).
ptarc(p0,t7,a3).
ptarc(p2,t0,a2).
ptarc(p4,t3,a8).
ptarcb(p4,t3,a4,a9).
ptarc(p5,t4,a0).
ptarc(p6,t1,a0).
ptarc(p6,t1,a8).
ptarc(p7,t6,a2).
ptarc(p7,t6,a7).
ptarc(p8,t0,a7).
ptarc(p9,t5,a11).
tparc(t0,p1,a7).
tparc(t0,p3,a2).
tparc(t1,p4,a8).
tparc(t1,p5,a0).
tparc(t2,p7,a9).
tparc(t3,p3,a8).
tparcb(t3,p3,a4,a9).
tparc(t4,p1,a0).
tparc(t5,p6,a11).
tparc(t6,p8,a7).
tparc(t6,p2,a2).
tparc(t7,p9,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a10,0).
holds(p0,a3,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p2,a2,0).
holds(p4,a8,0).
holds(p5,a0,0).
holds(p7,a7,0).
holds(p9,a11,0).
holdsbonds(p4,a4,a9,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
