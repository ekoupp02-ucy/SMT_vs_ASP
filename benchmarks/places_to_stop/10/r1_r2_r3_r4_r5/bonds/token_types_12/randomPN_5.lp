%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t5,a9).
ptarc(p2,t0,a3).
ptarc(p2,t8,a6).
ptarc(p3,t4,a7).
ptarc(p4,t2,a6).
ptarc(p5,t1,a7).
ptarc(p6,t6,a9).
ptarc(p7,t7,a8).
ptarcb(p7,t7,a3,a7).
ptarc(p8,t3,a0).
ptarc(p8,t3,a6).
ptarc(p8,t3,a1).
tparc(t0,p7,a3).
tparc(t1,p3,a7).
tparc(t2,p2,a6).
tparc(t3,p1,a6).
tparc(t3,p1,a1).
tparc(t3,p9,a0).
tparc(t4,p4,a7).
tparc(t5,p6,a9).
tparc(t6,p5,a9).
tparc(t7,p9,a8).
tparcb(t7,p9,a3,a7).
tparc(t8,p8,a6).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a10,0).
holds(p0,a11,0).
holds(p0,a2,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a9,0).
holds(p2,a6,0).
holds(p7,a8,0).
holds(p8,a0,0).
holds(p8,a1,0).
holdsbonds(p7,a3,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
