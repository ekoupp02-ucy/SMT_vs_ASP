%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarcb(p0,t4,a3,a5).
ptarc(p2,t1,a7).
ptarc(p2,t2,a13).
ptarc(p3,t3,a5).
ptarc(p4,t0,a5).
ptarc(p6,t5,a5).
ptarcb(p7,t0,a10,a3).
ptarc(p8,t6,a3).
ptarc(p9,t5,a3).
tparcb(t0,p3,a10,a3).
tparcb(t0,p3,a3,a5).
tparc(t1,p1,a7).
tparc(t2,p3,a13).
tparc(t3,p2,a5).
tparcb(t4,p9,a3,a5).
tparc(t5,p4,a5).
tparc(t5,p7,a3).
tparc(t6,p5,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a11,0).
holds(p0,a12,0).
holds(p0,a2,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p2,a13,0).
holds(p2,a7,0).
holdsbonds(p7,a10,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
