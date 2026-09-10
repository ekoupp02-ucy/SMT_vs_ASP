%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t4,a0).
ptarc(p2,t8,a12).
ptarc(p3,t0,a4).
ptarc(p4,t5,a11).
ptarc(p5,t1,a11).
ptarc(p6,t3,a12).
ptarc(p7,t6,a11).
ptarc(p8,t7,a4).
ptarcb(p8,t7,a4,a8).
ptarc(p9,t2,a13).
tparc(t0,p8,a4).
tparc(t1,p4,a11).
tparc(t2,p3,a13).
tparc(t3,p2,a12).
tparc(t4,p5,a0).
tparc(t5,p7,a11).
tparc(t6,p6,a11).
tparc(t7,p1,a4).
tparcb(t7,p1,a4,a8).
tparc(t8,p9,a12).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a10,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a9,0).
holds(p2,a12,0).
holds(p4,a11,0).
holds(p9,a13,0).
holdsbonds(p8,a4,a8,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
