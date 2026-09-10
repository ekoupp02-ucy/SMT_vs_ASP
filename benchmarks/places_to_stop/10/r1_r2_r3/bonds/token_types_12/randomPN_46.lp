%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a11).
ptarc(p2,t2,a11).
ptarc(p3,t5,a11).
ptarc(p4,t6,a1).
ptarc(p5,t8,a0).
ptarc(p6,t4,a11).
ptarcb(p6,t4,a0,a10).
ptarc(p7,t7,a1).
ptarc(p8,t0,a4).
ptarc(p9,t3,a1).
tparc(t0,p1,a4).
tparc(t1,p2,a11).
tparc(t2,p3,a11).
tparc(t3,p4,a1).
tparc(t4,p5,a11).
tparcb(t4,p5,a0,a10).
tparc(t5,p6,a11).
tparc(t6,p7,a1).
tparc(t7,p8,a1).
tparc(t8,p9,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a11,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p4,a1,0).
holds(p8,a4,0).
holdsbonds(p6,a0,a10,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
