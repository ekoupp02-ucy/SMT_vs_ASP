%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t6,a7).
ptarc(p2,t3,a3).
ptarc(p3,t1,a4).
ptarc(p4,t0,a6).
ptarc(p5,t8,a0).
ptarcb(p5,t8,a5,a6).
ptarc(p6,t5,a4).
ptarc(p7,t2,a3).
ptarc(p8,t4,a1).
ptarc(p9,t7,a2).
tparc(t0,p5,a6).
tparc(t1,p6,a4).
tparc(t2,p3,a3).
tparc(t3,p4,a3).
tparc(t4,p1,a1).
tparc(t5,p2,a4).
tparc(t6,p7,a7).
tparc(t7,p8,a2).
tparc(t8,p9,a0).
tparcb(t8,p9,a5,a6).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a10,0).
holds(p0,a11,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p2,a3,0).
holds(p3,a4,0).
holds(p5,a0,0).
holds(p8,a1,0).
holds(p9,a2,0).
holdsbonds(p5,a5,a6,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
