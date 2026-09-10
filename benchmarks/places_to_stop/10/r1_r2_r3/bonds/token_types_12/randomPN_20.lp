%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t3,a6).
ptarc(p2,t4,a2).
ptarcb(p2,t4,a3,a6).
ptarc(p3,t6,a7).
ptarc(p4,t8,a6).
ptarc(p5,t1,a2).
ptarc(p6,t7,a4).
ptarc(p7,t5,a4).
ptarc(p8,t0,a6).
ptarc(p9,t2,a7).
tparc(t0,p2,a6).
tparc(t1,p1,a2).
tparc(t2,p3,a7).
tparc(t3,p4,a6).
tparc(t4,p5,a2).
tparcb(t4,p5,a3,a6).
tparc(t5,p6,a4).
tparc(t6,p7,a7).
tparc(t7,p8,a4).
tparc(t8,p9,a6).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a10,0).
holds(p0,a11,0).
holds(p0,a5,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p2,a2,0).
holds(p3,a7,0).
holds(p6,a4,0).
holdsbonds(p2,a3,a6,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
