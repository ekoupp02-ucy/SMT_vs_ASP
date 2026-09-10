%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t6,a9).
ptarc(p2,t2,a13).
ptarc(p3,t0,a4).
ptarc(p3,t0,a2).
ptarc(p3,t0,a11).
ptarc(p5,t3,a11).
ptarc(p6,t5,a4).
ptarc(p7,t7,a4).
ptarcb(p7,t7,a11,a8).
ptarc(p8,t1,a13).
ptarc(p9,t4,a5).
tparcb(t0,p6,a2,a4).
tparc(t0,p5,a11).
tparc(t1,p2,a13).
tparc(t2,p3,a13).
tparc(t3,p4,a11).
tparc(t4,p1,a5).
tparc(t5,p7,a4).
tparc(t6,p8,a9).
tparc(t7,p9,a4).
tparcb(t7,p9,a11,a8).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a10,0).
holds(p0,a12,0).
holds(p0,a3,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a9,0).
holds(p2,a13,0).
holds(p3,a2,0).
holds(p3,a4,0).
holds(p9,a5,0).
holdsbonds(p7,a11,a8,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
