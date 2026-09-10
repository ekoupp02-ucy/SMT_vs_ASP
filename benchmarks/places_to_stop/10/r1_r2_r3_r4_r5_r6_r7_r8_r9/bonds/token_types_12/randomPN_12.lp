%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p2,t2,a4).
ptarc(p3,t0,a8).
ptarc(p4,t3,a0).
ptarcb(p5,t1,a0,a2).
ptarc(p6,t6,a2).
ptarc(p7,t5,a8).
ptarc(p8,t4,a5).
ptarc(p9,t7,a4).
tparc(t0,p7,a8).
tparcb(t1,p4,a0,a2).
tparc(t2,p9,a4).
tparc(t3,p2,a0).
tparc(t4,p5,a5).
tparc(t5,p1,a8).
tparc(t6,p8,a2).
tparc(t7,p3,a4).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a10,0).
holds(p0,a11,0).
holds(p0,a3,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a9,0).
holds(p2,a4,0).
holds(p3,a8,0).
holds(p8,a5,0).
holdsbonds(p5,a0,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
