%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a9).
ptarc(p2,t3,a0).
ptarc(p3,t1,a1).
ptarc(p4,t8,a0).
ptarc(p5,t4,a6).
ptarc(p6,t5,a1).
ptarc(p7,t7,a0).
ptarc(p8,t6,a8).
ptarcb(p8,t6,a5,a7).
ptarc(p9,t0,a0).
tparc(t0,p7,a0).
tparc(t1,p6,a1).
tparc(t2,p3,a9).
tparc(t3,p4,a0).
tparc(t4,p2,a6).
tparc(t5,p5,a1).
tparc(t6,p1,a8).
tparcb(t6,p1,a5,a7).
tparc(t7,p8,a0).
tparc(t8,p9,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a10,0).
holds(p0,a11,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a9,0).
holds(p2,a0,0).
holds(p3,a1,0).
holds(p5,a6,0).
holds(p8,a8,0).
holdsbonds(p8,a5,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
