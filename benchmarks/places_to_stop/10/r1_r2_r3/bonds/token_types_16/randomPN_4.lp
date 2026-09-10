%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t3,a13).
ptarc(p2,t6,a12).
ptarc(p3,t1,a12).
ptarc(p4,t2,a14).
ptarc(p5,t0,a13).
ptarc(p6,t5,a12).
ptarcb(p6,t5,a4,a9).
ptarc(p7,t4,a3).
ptarc(p8,t7,a3).
ptarc(p9,t8,a13).
tparc(t0,p1,a13).
tparc(t1,p6,a12).
tparc(t2,p3,a14).
tparc(t3,p9,a13).
tparc(t4,p8,a3).
tparc(t5,p2,a12).
tparcb(t5,p2,a4,a9).
tparc(t6,p7,a12).
tparc(t7,p5,a3).
tparc(t8,p4,a13).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a10,0).
holds(p0,a11,0).
holds(p0,a13,0).
holds(p0,a15,0).
holds(p0,a2,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p2,a12,0).
holds(p4,a14,0).
holds(p7,a3,0).
holdsbonds(p6,a4,a9,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
