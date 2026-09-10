%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a12).
ptarc(p2,t0,a9).
ptarc(p3,t2,a5).
ptarc(p4,t3,a15).
ptarc(p5,t4,a12).
ptarc(p6,t5,a5).
ptarc(p7,t6,a5).
ptarc(p8,t7,a12).
ptarc(p9,t8,a14).
ptarcb(p9,t8,a12,a9).
tparc(t0,p1,a9).
tparc(t1,p5,a12).
tparc(t2,p6,a5).
tparc(t3,p3,a15).
tparc(t4,p8,a12).
tparc(t5,p7,a5).
tparc(t6,p2,a5).
tparc(t7,p9,a12).
tparc(t8,p4,a14).
tparcb(t8,p4,a12,a9).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a10,0).
holds(p0,a11,0).
holds(p0,a13,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p3,a5,0).
holds(p4,a15,0).
holds(p9,a14,0).
holdsbonds(p9,a12,a9,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
