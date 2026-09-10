%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a4).
ptarcb(p0,t1,a15,a5).
ptarc(p2,t4,a13).
ptarc(p2,t4,a8).
ptarc(p2,t6,a15).
ptarcb(p3,t2,a15,a5).
ptarc(p4,t3,a15).
ptarc(p5,t5,a15).
ptarc(p6,t0,a13).
ptarcb(p6,t0,a11,a12).
ptarc(p8,t7,a13).
tparc(t0,p1,a13).
tparcb(t0,p8,a11,a12).
tparcb(t1,p3,a15,a5).
tparc(t1,p9,a4).
tparcb(t2,p4,a15,a5).
tparc(t3,p5,a15).
tparc(t4,p1,a8).
tparc(t4,p8,a13).
tparc(t5,p2,a15).
tparc(t6,p6,a15).
tparc(t7,p7,a13).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a10,0).
holds(p0,a14,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a9,0).
holds(p2,a13,0).
holds(p2,a8,0).
holdsbonds(p0,a15,a5,0).
holdsbonds(p6,a11,a12,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
