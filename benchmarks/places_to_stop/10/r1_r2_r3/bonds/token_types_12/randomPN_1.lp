%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t5,a7).
ptarc(p2,t7,a1).
ptarc(p3,t2,a1).
ptarc(p4,t3,a7).
ptarc(p5,t4,a1).
ptarc(p6,t1,a7).
ptarc(p7,t6,a1).
ptarc(p8,t0,a1).
ptarc(p9,t8,a1).
ptarcb(p9,t8,a0,a7).
tparc(t0,p7,a1).
tparc(t1,p4,a7).
tparc(t2,p5,a1).
tparc(t3,p3,a7).
tparc(t4,p2,a1).
tparc(t5,p6,a7).
tparc(t6,p1,a1).
tparc(t7,p9,a1).
tparc(t8,p8,a1).
tparcb(t8,p8,a0,a7).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a10,0).
holds(p0,a11,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p2,a1,0).
holdsbonds(p9,a0,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
