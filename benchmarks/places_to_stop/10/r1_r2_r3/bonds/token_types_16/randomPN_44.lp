%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t6,a11).
ptarc(p2,t3,a12).
ptarc(p3,t2,a12).
ptarc(p4,t8,a12).
ptarc(p5,t0,a4).
ptarc(p6,t4,a4).
ptarc(p7,t1,a1).
ptarc(p8,t7,a1).
ptarc(p9,t5,a7).
ptarcb(p9,t5,a12,a14).
tparc(t0,p1,a4).
tparc(t1,p8,a1).
tparc(t2,p2,a12).
tparc(t3,p4,a12).
tparc(t4,p5,a4).
tparc(t5,p6,a7).
tparcb(t5,p6,a12,a14).
tparc(t6,p7,a11).
tparc(t7,p3,a1).
tparc(t8,p9,a12).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a10,0).
holds(p0,a11,0).
holds(p0,a13,0).
holds(p0,a15,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p5,a4,0).
holds(p7,a1,0).
holds(p9,a7,0).
holdsbonds(p9,a12,a14,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
