%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a6).
ptarc(p0,t2,a11).
ptarc(p0,t2,a2).
ptarc(p0,t2,a6).
ptarc(p2,t0,a2).
ptarcb(p3,t3,a10,a4).
ptarc(p3,t7,a11).
ptarc(p3,t7,a9).
ptarc(p3,t7,a8).
ptarc(p4,t4,a10).
ptarcb(p6,t5,a11,a2).
ptarc(p7,t6,a2).
ptarc(p9,t8,a10).
tparc(t0,p7,a2).
tparc(t1,p2,a6).
tparc(t2,p6,a11).
tparc(t2,p8,a6).
tparc(t2,p8,a2).
tparcb(t3,p1,a10,a4).
tparc(t4,p3,a10).
tparcb(t5,p2,a11,a2).
tparc(t6,p4,a2).
tparcb(t7,p1,a8,a9).
tparc(t7,p5,a11).
tparc(t8,p5,a10).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a3,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p3,a8,0).
holds(p3,a9,0).
holdsbonds(p3,a10,a4,0).
holdsbonds(p6,a11,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
