%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t7,a11).
ptarc(p2,t6,a4).
ptarc(p3,t2,a4).
ptarc(p4,t5,a2).
ptarcb(p4,t5,a1,a5).
ptarc(p5,t4,a7).
ptarc(p6,t0,a5).
ptarc(p7,t3,a7).
ptarc(p8,t1,a7).
ptarc(p9,t8,a7).
tparc(t0,p1,a5).
tparc(t1,p5,a7).
tparc(t2,p2,a4).
tparc(t3,p9,a7).
tparc(t4,p3,a7).
tparc(t5,p6,a2).
tparcb(t5,p6,a1,a5).
tparc(t6,p7,a4).
tparc(t7,p8,a11).
tparc(t8,p4,a7).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a10,0).
holds(p0,a11,0).
holds(p0,a3,0).
holds(p0,a6,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p2,a4,0).
holds(p4,a2,0).
holds(p5,a7,0).
holdsbonds(p4,a1,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
