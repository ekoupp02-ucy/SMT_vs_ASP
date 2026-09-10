%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a0).
ptarcb(p0,t1,a0,a7).
ptarc(p2,t4,a5).
ptarc(p3,t3,a1).
ptarc(p4,t2,a1).
ptarc(p4,t2,a8).
ptarc(p6,t0,a1).
ptarc(p7,t5,a7).
ptarc(p8,t6,a1).
ptarc(p9,t7,a0).
tparc(t0,p3,a1).
tparc(t1,p9,a0).
tparcb(t1,p9,a0,a7).
tparc(t2,p5,a8).
tparc(t2,p1,a1).
tparc(t3,p8,a1).
tparc(t4,p6,a5).
tparc(t5,p2,a7).
tparc(t6,p4,a1).
tparc(t7,p7,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a10,0).
holds(p0,a11,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a6,0).
holds(p0,a9,0).
holds(p2,a5,0).
holds(p3,a1,0).
holds(p4,a8,0).
holdsbonds(p0,a0,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
