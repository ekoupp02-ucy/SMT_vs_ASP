%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t6,a5).
ptarcb(p0,t6,a11,a12).
ptarc(p2,t5,a1).
ptarc(p3,t2,a1).
ptarc(p4,t3,a13).
ptarc(p5,t4,a13).
ptarc(p6,t7,a1).
ptarc(p7,t8,a5).
ptarc(p8,t0,a13).
ptarc(p9,t1,a1).
tparc(t0,p4,a13).
tparc(t1,p3,a1).
tparc(t2,p2,a1).
tparc(t3,p5,a13).
tparc(t4,p1,a13).
tparc(t5,p6,a1).
tparc(t6,p7,a5).
tparcb(t6,p7,a11,a12).
tparc(t7,p8,a1).
tparc(t8,p9,a5).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a10,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p2,a1,0).
holds(p4,a13,0).
holdsbonds(p0,a11,a12,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
