%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a13).
ptarc(p4,t1,a7).
ptarc(p5,t3,a7).
ptarcb(p5,t3,a13,a3).
ptarc(p6,t4,a13).
ptarc(p7,t6,a13).
ptarc(p8,t5,a0).
ptarc(p9,t0,a2).
ptarc(p9,t0,a0).
ptarc(p9,t0,a7).
ptarc(p9,t0,a12).
ptarc(p9,t0,a5).
tparcb(t0,p2,a12,a5).
tparc(t0,p4,a7).
tparc(t0,p8,a2).
tparc(t0,p8,a0).
tparc(t1,p1,a7).
tparc(t2,p5,a13).
tparc(t3,p6,a7).
tparcb(t3,p6,a13,a3).
tparc(t4,p7,a13).
tparc(t5,p3,a0).
tparc(t6,p9,a13).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a10,0).
holds(p0,a11,0).
holds(p0,a4,0).
holds(p0,a6,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p4,a7,0).
holds(p8,a0,0).
holds(p9,a12,0).
holds(p9,a2,0).
holds(p9,a5,0).
holdsbonds(p5,a13,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
