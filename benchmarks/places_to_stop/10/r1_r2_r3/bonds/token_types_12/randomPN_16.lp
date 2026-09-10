%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t8,a4).
ptarc(p2,t1,a4).
ptarc(p3,t6,a5).
ptarc(p4,t5,a7).
ptarc(p5,t4,a5).
ptarc(p6,t0,a4).
ptarcb(p6,t0,a5,a7).
ptarc(p7,t2,a0).
ptarc(p8,t7,a0).
ptarc(p9,t3,a7).
tparc(t0,p5,a4).
tparcb(t0,p5,a5,a7).
tparc(t1,p1,a4).
tparc(t2,p8,a0).
tparc(t3,p4,a7).
tparc(t4,p3,a5).
tparc(t5,p6,a7).
tparc(t6,p7,a5).
tparc(t7,p2,a0).
tparc(t8,p9,a4).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a10,0).
holds(p0,a11,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a6,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p7,a0,0).
holdsbonds(p6,a5,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
