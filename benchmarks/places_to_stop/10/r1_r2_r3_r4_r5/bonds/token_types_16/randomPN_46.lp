%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a15).
ptarc(p2,t0,a0).
ptarcb(p2,t0,a11,a8).
ptarc(p2,t7,a13).
ptarc(p2,t7,a11).
ptarc(p3,t2,a8).
ptarc(p5,t5,a13).
ptarc(p6,t3,a5).
ptarcb(p7,t4,a0,a13).
ptarc(p8,t6,a8).
ptarc(p9,t8,a15).
tparc(t0,p4,a0).
tparcb(t0,p4,a11,a8).
tparc(t1,p9,a15).
tparc(t2,p2,a8).
tparc(t3,p1,a5).
tparcb(t4,p5,a0,a13).
tparc(t5,p6,a13).
tparc(t6,p7,a8).
tparc(t7,p8,a11).
tparc(t7,p4,a13).
tparc(t8,p3,a15).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a10,0).
holds(p0,a12,0).
holds(p0,a14,0).
holds(p0,a15,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a9,0).
holds(p6,a5,0).
holdsbonds(p2,a11,a8,0).
holdsbonds(p7,a0,a13,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
