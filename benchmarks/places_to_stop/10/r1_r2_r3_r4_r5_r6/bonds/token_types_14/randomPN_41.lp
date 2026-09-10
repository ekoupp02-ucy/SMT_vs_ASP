%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t3,a3).
ptarc(p2,t1,a10).
ptarc(p3,t2,a12).
ptarc(p4,t0,a5).
ptarc(p5,t4,a4).
ptarc(p5,t4,a12).
ptarc(p5,t4,a13).
ptarcb(p5,t4,a2,a5).
ptarc(p6,t0,a13).
ptarc(p7,t5,a1).
ptarc(p7,t5,a0).
ptarc(p8,t0,a12).
tparc(t0,p3,a12).
tparc(t0,p3,a13).
tparc(t0,p7,a5).
tparc(t1,p3,a10).
tparc(t2,p2,a12).
tparc(t3,p5,a3).
tparc(t4,p8,a12).
tparcb(t4,p8,a2,a5).
tparcb(t4,p6,a13,a4).
tparc(t5,p1,a1).
tparc(t5,p9,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a11,0).
holds(p0,a3,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p2,a10,0).
holds(p3,a12,0).
holds(p5,a13,0).
holds(p5,a4,0).
holds(p7,a0,0).
holds(p7,a1,0).
holdsbonds(p5,a2,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
