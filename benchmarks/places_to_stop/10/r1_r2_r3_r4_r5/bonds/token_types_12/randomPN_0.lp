%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t7,a10).
ptarc(p2,t6,a6).
ptarc(p3,t2,a3).
ptarc(p4,t3,a0).
ptarc(p4,t3,a6).
ptarc(p4,t3,a10).
ptarc(p4,t3,a11).
ptarc(p5,t4,a6).
ptarc(p7,t5,a6).
ptarc(p8,t0,a11).
ptarcb(p8,t0,a3,a4).
ptarc(p9,t1,a6).
tparc(t0,p3,a11).
tparcb(t0,p3,a3,a4).
tparc(t1,p5,a6).
tparc(t2,p4,a3).
tparc(t3,p1,a10).
tparc(t3,p1,a6).
tparc(t3,p6,a0).
tparc(t3,p6,a11).
tparc(t4,p7,a6).
tparc(t5,p2,a6).
tparc(t6,p8,a6).
tparc(t7,p9,a10).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a10,0).
holds(p0,a2,0).
holds(p0,a5,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p2,a6,0).
holds(p4,a0,0).
holds(p4,a11,0).
holdsbonds(p8,a3,a4,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
