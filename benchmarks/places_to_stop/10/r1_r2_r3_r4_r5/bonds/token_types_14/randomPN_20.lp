%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t5,a12).
ptarc(p2,t4,a9).
ptarc(p2,t4,a13).
ptarc(p3,t3,a13).
ptarc(p4,t0,a7).
ptarc(p6,t1,a1).
ptarc(p6,t6,a12).
ptarc(p7,t8,a12).
ptarc(p8,t7,a13).
ptarcb(p9,t2,a13,a9).
tparc(t0,p1,a7).
tparc(t1,p7,a1).
tparcb(t2,p3,a13,a9).
tparc(t3,p4,a13).
tparc(t4,p9,a13).
tparc(t4,p5,a9).
tparc(t5,p6,a12).
tparc(t6,p7,a12).
tparc(t7,p2,a13).
tparc(t8,p8,a12).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a10,0).
holds(p0,a11,0).
holds(p0,a12,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a8,0).
holds(p4,a7,0).
holds(p6,a1,0).
holdsbonds(p9,a13,a9,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
