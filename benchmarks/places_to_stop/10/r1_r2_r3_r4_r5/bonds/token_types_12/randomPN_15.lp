%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t4,a11).
ptarc(p0,t7,a4).
ptarc(p3,t2,a3).
ptarc(p4,t8,a3).
ptarc(p5,t3,a2).
ptarc(p6,t5,a2).
ptarc(p7,t6,a3).
ptarc(p8,t1,a3).
ptarc(p9,t0,a7).
ptarcb(p9,t0,a0,a2).
tparc(t0,p1,a7).
tparcb(t0,p1,a0,a2).
tparc(t1,p3,a3).
tparc(t2,p7,a3).
tparc(t3,p6,a2).
tparc(t4,p3,a11).
tparc(t5,p2,a2).
tparc(t6,p4,a3).
tparc(t7,p8,a4).
tparc(t8,p9,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a10,0).
holds(p0,a11,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p3,a3,0).
holds(p9,a7,0).
holdsbonds(p9,a0,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
