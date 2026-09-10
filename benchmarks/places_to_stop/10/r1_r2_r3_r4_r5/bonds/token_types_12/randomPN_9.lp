%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t4,a3).
ptarc(p3,t1,a1).
ptarcb(p3,t1,a5,a6).
ptarc(p4,t2,a5).
ptarc(p5,t5,a8).
ptarc(p6,t0,a8).
ptarc(p6,t0,a5).
ptarc(p6,t0,a7).
ptarc(p7,t6,a8).
ptarc(p8,t3,a8).
ptarc(p9,t7,a3).
tparc(t0,p3,a5).
tparcb(t0,p5,a7,a8).
tparc(t1,p4,a1).
tparcb(t1,p4,a5,a6).
tparc(t2,p2,a5).
tparc(t3,p1,a8).
tparc(t4,p9,a3).
tparc(t5,p7,a8).
tparc(t6,p8,a8).
tparc(t7,p6,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a10,0).
holds(p0,a11,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a9,0).
holds(p3,a1,0).
holds(p5,a8,0).
holds(p6,a7,0).
holdsbonds(p3,a5,a6,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
