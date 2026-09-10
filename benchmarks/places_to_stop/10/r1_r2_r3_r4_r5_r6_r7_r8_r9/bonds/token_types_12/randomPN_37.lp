%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t5,a3).
ptarc(p3,t0,a10).
ptarc(p4,t2,a6).
ptarc(p6,t1,a6).
ptarcb(p6,t1,a5,a7).
ptarc(p7,t0,a11).
ptarc(p7,t0,a6).
ptarc(p7,t0,a8).
ptarc(p7,t0,a0).
ptarc(p7,t0,a2).
ptarc(p8,t4,a2).
ptarc(p9,t3,a10).
tparc(t0,p1,a0).
tparc(t0,p1,a8).
tparc(t0,p5,a10).
tparc(t0,p7,a11).
tparc(t0,p7,a6).
tparc(t0,p8,a2).
tparc(t1,p4,a6).
tparcb(t1,p4,a5,a7).
tparc(t2,p3,a6).
tparc(t3,p6,a10).
tparc(t4,p2,a2).
tparc(t5,p9,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a9,0).
holds(p3,a10,0).
holds(p4,a6,0).
holds(p7,a0,0).
holds(p7,a11,0).
holds(p7,a2,0).
holds(p7,a8,0).
holdsbonds(p6,a5,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
