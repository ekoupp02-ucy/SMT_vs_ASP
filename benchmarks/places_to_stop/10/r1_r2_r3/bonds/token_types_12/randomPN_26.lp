%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t5,a5).
ptarc(p2,t4,a11).
ptarc(p3,t2,a9).
ptarcb(p3,t2,a11,a2).
ptarc(p4,t1,a7).
ptarc(p5,t3,a4).
ptarc(p6,t8,a5).
ptarc(p7,t0,a11).
ptarc(p8,t7,a5).
ptarc(p9,t6,a10).
tparc(t0,p3,a11).
tparc(t1,p1,a7).
tparc(t2,p2,a9).
tparcb(t2,p2,a11,a2).
tparc(t3,p4,a4).
tparc(t4,p5,a11).
tparc(t5,p8,a5).
tparc(t6,p7,a10).
tparc(t7,p6,a5).
tparc(t8,p9,a5).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a3,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a8,0).
holds(p3,a9,0).
holds(p4,a7,0).
holds(p5,a4,0).
holds(p9,a10,0).
holdsbonds(p3,a11,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
