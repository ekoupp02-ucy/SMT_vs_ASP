%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t7,a8).
ptarc(p2,t6,a9).
ptarc(p4,t2,a9).
ptarc(p5,t3,a9).
ptarc(p6,t4,a5).
ptarc(p7,t5,a9).
ptarc(p8,t1,a3).
ptarc(p8,t1,a9).
ptarcb(p8,t1,a0,a12).
ptarc(p9,t0,a9).
tparc(t0,p4,a9).
tparcb(t1,p1,a0,a12).
tparcb(t1,p1,a12,a3).
tparc(t1,p7,a9).
tparc(t2,p2,a9).
tparc(t3,p3,a9).
tparc(t4,p5,a5).
tparc(t5,p6,a9).
tparc(t6,p8,a9).
tparc(t7,p9,a8).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a10,0).
holds(p0,a11,0).
holds(p0,a13,0).
holds(p0,a2,0).
holds(p0,a4,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p2,a9,0).
holds(p6,a5,0).
holds(p8,a3,0).
holdsbonds(p8,a0,a12,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
