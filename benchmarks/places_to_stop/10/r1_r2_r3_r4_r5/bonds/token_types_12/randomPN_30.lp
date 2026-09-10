%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t6,a10).
ptarc(p3,t3,a10).
ptarcb(p3,t3,a5,a8).
ptarc(p5,t2,a11).
ptarc(p6,t4,a5).
ptarc(p7,t0,a10).
ptarc(p7,t0,a7).
ptarc(p7,t0,a11).
ptarc(p7,t0,a6).
ptarc(p7,t0,a3).
ptarc(p7,t0,a1).
ptarc(p8,t5,a1).
ptarc(p9,t1,a5).
tparcb(t0,p5,a11,a6).
tparc(t0,p8,a1).
tparc(t0,p8,a3).
tparc(t0,p2,a10).
tparc(t0,p2,a7).
tparc(t1,p3,a5).
tparc(t2,p4,a11).
tparc(t3,p6,a10).
tparcb(t3,p6,a5,a8).
tparc(t4,p7,a5).
tparc(t5,p1,a1).
tparc(t6,p9,a10).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a10,0).
holds(p0,a2,0).
holds(p0,a4,0).
holds(p0,a9,0).
holds(p5,a11,0).
holds(p7,a1,0).
holds(p7,a3,0).
holds(p7,a6,0).
holds(p7,a7,0).
holdsbonds(p3,a5,a8,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
