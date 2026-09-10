%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a10).
ptarc(p0,t1,a4).
ptarcb(p0,t1,a5,a8).
ptarcb(p0,t2,a4,a6).
ptarc(p4,t3,a6).
ptarc(p4,t7,a7).
ptarcb(p5,t6,a5,a8).
ptarc(p6,t0,a8).
ptarc(p6,t0,a4).
ptarc(p7,t5,a7).
ptarc(p8,t4,a8).
ptarc(p9,t8,a4).
tparc(t0,p9,a4).
tparc(t0,p1,a8).
tparc(t1,p2,a4).
tparcb(t1,p2,a5,a8).
tparc(t1,p5,a10).
tparcb(t2,p5,a4,a6).
tparc(t3,p3,a6).
tparc(t4,p6,a8).
tparc(t5,p4,a7).
tparcb(t6,p8,a5,a8).
tparc(t7,p3,a7).
tparc(t8,p7,a4).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a10,0).
holds(p0,a11,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a9,0).
holds(p4,a7,0).
holdsbonds(p0,a4,a6,0).
holdsbonds(p0,a5,a8,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
