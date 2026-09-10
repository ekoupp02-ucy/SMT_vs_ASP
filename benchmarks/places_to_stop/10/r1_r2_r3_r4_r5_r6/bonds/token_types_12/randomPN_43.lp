%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t6,a5).
ptarc(p2,t1,a0).
ptarc(p2,t1,a5).
ptarc(p3,t2,a8).
ptarc(p4,t5,a8).
ptarc(p5,t3,a8).
ptarc(p6,t0,a8).
ptarc(p6,t7,a11).
ptarc(p7,t4,a0).
ptarcb(p7,t4,a11,a4).
ptarc(p9,t8,a0).
tparc(t0,p3,a8).
tparc(t1,p9,a0).
tparc(t1,p1,a5).
tparc(t2,p2,a8).
tparc(t3,p4,a8).
tparc(t4,p5,a0).
tparcb(t4,p5,a11,a4).
tparc(t5,p6,a8).
tparc(t6,p7,a5).
tparc(t7,p3,a11).
tparc(t8,p8,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a10,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a9,0).
holds(p2,a0,0).
holds(p3,a8,0).
holdsbonds(p7,a11,a4,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
