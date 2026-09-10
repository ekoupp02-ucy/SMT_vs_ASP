%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t3,a5).
ptarc(p2,t5,a0).
ptarc(p3,t4,a11).
ptarc(p4,t2,a14).
ptarc(p5,t6,a11).
ptarc(p6,t0,a8).
ptarcb(p6,t0,a14,a2).
ptarc(p7,t1,a12).
ptarc(p8,t7,a14).
ptarc(p9,t8,a12).
tparc(t0,p1,a8).
tparcb(t0,p1,a14,a2).
tparc(t1,p9,a12).
tparc(t2,p8,a14).
tparc(t3,p4,a5).
tparc(t4,p5,a11).
tparc(t5,p6,a0).
tparc(t6,p7,a11).
tparc(t7,p3,a14).
tparc(t8,p2,a12).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a10,0).
holds(p0,a13,0).
holds(p0,a15,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a9,0).
holds(p2,a0,0).
holds(p3,a11,0).
holds(p6,a8,0).
holds(p7,a12,0).
holdsbonds(p6,a14,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
