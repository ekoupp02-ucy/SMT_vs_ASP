%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a10).
ptarc(p2,t2,a10).
ptarcb(p2,t2,a11,a2).
ptarc(p3,t3,a11).
ptarc(p4,t4,a11).
ptarc(p5,t3,a3).
ptarc(p5,t6,a2).
ptarc(p6,t0,a9).
ptarc(p7,t7,a9).
ptarc(p8,t5,a5).
ptarc(p9,t1,a2).
tparc(t0,p7,a9).
tparc(t1,p5,a2).
tparc(t1,p2,a10).
tparc(t2,p9,a10).
tparcb(t2,p9,a11,a2).
tparc(t3,p4,a3).
tparc(t3,p4,a11).
tparc(t4,p6,a11).
tparc(t5,p1,a5).
tparc(t6,p5,a2).
tparc(t7,p8,a9).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a10,0).
holds(p0,a4,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p5,a3,0).
holds(p6,a9,0).
holds(p8,a5,0).
holdsbonds(p2,a11,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
