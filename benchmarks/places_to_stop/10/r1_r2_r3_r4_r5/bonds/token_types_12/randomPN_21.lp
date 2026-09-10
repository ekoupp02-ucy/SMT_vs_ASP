%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a8).
ptarc(p2,t0,a8).
ptarc(p2,t0,a5).
ptarcb(p2,t0,a1,a3).
ptarc(p3,t3,a8).
ptarc(p4,t1,a0).
ptarc(p5,t4,a2).
ptarc(p6,t5,a8).
ptarc(p8,t6,a5).
ptarc(p9,t7,a5).
tparc(t0,p8,a8).
tparcb(t0,p8,a1,a3).
tparcb(t0,p8,a3,a5).
tparc(t1,p2,a0).
tparc(t2,p3,a8).
tparc(t3,p6,a8).
tparc(t4,p4,a2).
tparc(t5,p5,a8).
tparc(t6,p9,a5).
tparc(t7,p1,a5).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a10,0).
holds(p0,a11,0).
holds(p0,a4,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p2,a5,0).
holds(p4,a0,0).
holds(p5,a2,0).
holdsbonds(p2,a1,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
