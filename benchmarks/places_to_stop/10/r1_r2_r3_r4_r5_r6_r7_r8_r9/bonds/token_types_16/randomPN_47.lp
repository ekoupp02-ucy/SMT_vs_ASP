%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarcb(p0,t1,a4,a8).
ptarc(p2,t4,a13).
ptarc(p3,t3,a8).
ptarc(p4,t2,a8).
ptarc(p5,t4,a8).
ptarc(p7,t0,a4).
ptarc(p7,t0,a3).
ptarcb(p7,t0,a13,a14).
ptarc(p9,t5,a4).
tparc(t0,p1,a3).
tparcb(t0,p1,a13,a14).
tparc(t0,p9,a4).
tparcb(t1,p4,a4,a8).
tparc(t2,p3,a8).
tparc(t3,p5,a8).
tparc(t4,p7,a13).
tparc(t4,p8,a8).
tparc(t5,p6,a4).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a10,0).
holds(p0,a11,0).
holds(p0,a12,0).
holds(p0,a15,0).
holds(p0,a2,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a9,0).
holds(p7,a3,0).
holdsbonds(p0,a4,a8,0).
holdsbonds(p7,a13,a14,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
