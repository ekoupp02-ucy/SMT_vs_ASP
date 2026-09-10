%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t5,a5).
ptarc(p2,t4,a11).
ptarc(p3,t3,a5).
ptarcb(p3,t3,a13,a5).
ptarc(p4,t2,a1).
ptarc(p5,t0,a12).
ptarc(p6,t1,a11).
ptarc(p7,t6,a1).
ptarc(p8,t8,a12).
ptarc(p9,t7,a5).
tparc(t0,p8,a12).
tparc(t1,p2,a11).
tparc(t2,p7,a1).
tparc(t3,p4,a5).
tparcb(t3,p4,a13,a5).
tparc(t4,p5,a11).
tparc(t5,p6,a5).
tparc(t6,p1,a1).
tparc(t7,p3,a5).
tparc(t8,p9,a12).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a10,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p2,a11,0).
holds(p4,a1,0).
holds(p5,a12,0).
holdsbonds(p3,a13,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
