%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t5,a8).
ptarc(p2,t8,a6).
ptarc(p3,t1,a6).
ptarc(p4,t7,a3).
ptarcb(p4,t7,a11,a3).
ptarc(p5,t4,a6).
ptarc(p6,t2,a11).
ptarc(p7,t6,a6).
ptarc(p8,t3,a8).
ptarc(p9,t0,a3).
tparc(t0,p4,a3).
tparc(t1,p5,a6).
tparc(t2,p3,a11).
tparc(t3,p1,a8).
tparc(t4,p7,a6).
tparc(t5,p6,a8).
tparc(t6,p2,a6).
tparc(t7,p8,a3).
tparcb(t7,p8,a11,a3).
tparc(t8,p9,a6).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a10,0).
holds(p0,a12,0).
holds(p0,a13,0).
holds(p0,a2,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p2,a6,0).
holdsbonds(p4,a11,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
