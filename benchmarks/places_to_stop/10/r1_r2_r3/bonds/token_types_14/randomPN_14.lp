%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t5,a5).
ptarc(p2,t3,a11).
ptarc(p3,t4,a7).
ptarc(p4,t0,a0).
ptarc(p5,t2,a1).
ptarc(p6,t1,a2).
ptarcb(p6,t1,a11,a7).
ptarc(p7,t6,a11).
ptarc(p8,t7,a7).
ptarc(p9,t8,a0).
tparc(t0,p9,a0).
tparc(t1,p8,a2).
tparcb(t1,p8,a11,a7).
tparc(t2,p1,a1).
tparc(t3,p7,a11).
tparc(t4,p5,a7).
tparc(t5,p6,a5).
tparc(t6,p4,a11).
tparc(t7,p2,a7).
tparc(t8,p3,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a10,0).
holds(p0,a12,0).
holds(p0,a13,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p4,a0,0).
holds(p5,a1,0).
holds(p6,a2,0).
holdsbonds(p6,a11,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
