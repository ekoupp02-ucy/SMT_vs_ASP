%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a1).
ptarc(p2,t6,a1).
ptarc(p3,t0,a11).
ptarc(p4,t3,a11).
ptarc(p5,t4,a14).
ptarc(p6,t8,a11).
ptarcb(p6,t8,a11,a8).
ptarc(p7,t2,a14).
ptarc(p8,t7,a13).
ptarc(p9,t5,a13).
tparc(t0,p6,a11).
tparc(t1,p2,a1).
tparc(t2,p5,a14).
tparc(t3,p1,a11).
tparc(t4,p3,a14).
tparc(t5,p8,a13).
tparc(t6,p7,a1).
tparc(t7,p4,a13).
tparc(t8,p9,a11).
tparcb(t8,p9,a11,a8).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a10,0).
holds(p0,a12,0).
holds(p0,a15,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a9,0).
holds(p5,a14,0).
holds(p8,a13,0).
holdsbonds(p6,a11,a8,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
