%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a2).
ptarc(p0,t1,a4).
ptarcb(p0,t1,a13,a6).
ptarc(p2,t3,a13).
ptarc(p3,t0,a2).
ptarc(p4,t0,a13).
ptarc(p5,t0,a6).
ptarc(p7,t2,a8).
ptarc(p8,t4,a8).
ptarc(p9,t5,a2).
tparc(t0,p1,a6).
tparc(t0,p2,a13).
tparc(t0,p9,a2).
tparc(t1,p3,a2).
tparcb(t1,p3,a13,a6).
tparc(t1,p4,a4).
tparc(t2,p8,a8).
tparc(t3,p7,a13).
tparc(t4,p2,a8).
tparc(t5,p6,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a10,0).
holds(p0,a11,0).
holds(p0,a12,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a7,0).
holds(p0,a9,0).
holds(p7,a8,0).
holdsbonds(p0,a13,a6,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
