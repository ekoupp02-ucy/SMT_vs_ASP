%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t0,a5).
ptarcb(p0,t0,a11,a6).
ptarc(p0,t1,a10).
ptarcb(p0,t1,a5,a6).
ptarc(p3,t2,a10).
ptarc(p4,t3,a3).
ptarc(p5,t4,a3).
ptarc(p6,t5,a5).
ptarc(p7,t6,a10).
ptarc(p8,t7,a5).
ptarc(p9,t8,a5).
tparcb(t0,p1,a11,a6).
tparc(t0,p8,a5).
tparc(t1,p3,a10).
tparcb(t1,p9,a5,a6).
tparc(t2,p7,a10).
tparc(t3,p5,a3).
tparc(t4,p2,a3).
tparc(t5,p6,a5).
tparc(t6,p4,a10).
tparc(t7,p6,a5).
tparc(t8,p6,a5).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a10,0).
holds(p0,a2,0).
holds(p0,a4,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p4,a3,0).
holdsbonds(p0,a11,a6,0).
holdsbonds(p0,a5,a6,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
