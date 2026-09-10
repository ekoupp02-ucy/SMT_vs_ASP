%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t5,a1).
ptarc(p2,t6,a2).
ptarc(p3,t2,a7).
ptarc(p3,t2,a6).
ptarc(p3,t2,a5).
ptarc(p4,t6,a7).
ptarc(p5,t3,a5).
ptarc(p6,t0,a10).
ptarc(p7,t4,a6).
ptarc(p8,t1,a8).
ptarcb(p8,t1,a0,a7).
ptarc(p9,t7,a1).
tparc(t0,p3,a10).
tparc(t1,p1,a8).
tparcb(t1,p1,a0,a7).
tparcb(t2,p4,a6,a7).
tparc(t2,p5,a5).
tparc(t3,p2,a5).
tparc(t4,p6,a6).
tparc(t5,p9,a1).
tparcb(t6,p8,a2,a7).
tparc(t7,p7,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a11,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a9,0).
holds(p2,a2,0).
holds(p3,a5,0).
holds(p3,a6,0).
holds(p6,a10,0).
holds(p8,a8,0).
holdsbonds(p8,a0,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
