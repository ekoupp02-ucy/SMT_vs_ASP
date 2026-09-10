%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a13).
ptarc(p2,t4,a13).
ptarc(p3,t6,a14).
ptarc(p4,t3,a13).
ptarc(p5,t2,a14).
ptarc(p6,t7,a5).
ptarc(p7,t0,a5).
ptarc(p8,t5,a12).
ptarcb(p8,t5,a14,a5).
ptarc(p9,t8,a5).
tparc(t0,p6,a5).
tparc(t1,p4,a13).
tparc(t2,p3,a14).
tparc(t3,p2,a13).
tparc(t4,p5,a13).
tparc(t5,p9,a12).
tparcb(t5,p9,a14,a5).
tparc(t6,p7,a14).
tparc(t7,p8,a5).
tparc(t8,p1,a5).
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
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p8,a12,0).
holdsbonds(p8,a14,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
