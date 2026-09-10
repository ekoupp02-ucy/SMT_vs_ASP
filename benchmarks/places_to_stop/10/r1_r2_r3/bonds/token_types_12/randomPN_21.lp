%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t6,a7).
ptarc(p2,t1,a11).
ptarc(p3,t2,a11).
ptarc(p4,t3,a9).
ptarc(p5,t0,a11).
ptarc(p6,t5,a10).
ptarcb(p6,t5,a1,a8).
ptarc(p7,t7,a7).
ptarc(p8,t4,a8).
ptarc(p9,t8,a11).
tparc(t0,p3,a11).
tparc(t1,p1,a11).
tparc(t2,p9,a11).
tparc(t3,p2,a9).
tparc(t4,p6,a8).
tparc(t5,p5,a10).
tparcb(t5,p5,a1,a8).
tparc(t6,p7,a7).
tparc(t7,p8,a7).
tparc(t8,p4,a11).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p2,a11,0).
holds(p4,a9,0).
holds(p6,a10,0).
holdsbonds(p6,a1,a8,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
