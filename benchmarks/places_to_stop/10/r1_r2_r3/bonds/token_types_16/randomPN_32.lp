%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a6).
ptarc(p2,t5,a11).
ptarc(p3,t1,a11).
ptarc(p4,t3,a11).
ptarcb(p4,t3,a6,a8).
ptarc(p5,t6,a1).
ptarc(p6,t0,a1).
ptarc(p7,t8,a1).
ptarc(p8,t7,a11).
ptarc(p9,t4,a15).
tparc(t0,p5,a1).
tparc(t1,p2,a11).
tparc(t2,p4,a6).
tparc(t3,p3,a11).
tparcb(t3,p3,a6,a8).
tparc(t4,p1,a15).
tparc(t5,p8,a11).
tparc(t6,p7,a1).
tparc(t7,p6,a11).
tparc(t8,p9,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a10,0).
holds(p0,a12,0).
holds(p0,a13,0).
holds(p0,a14,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a7,0).
holds(p0,a9,0).
holds(p2,a11,0).
holds(p5,a1,0).
holds(p9,a15,0).
holdsbonds(p4,a6,a8,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
