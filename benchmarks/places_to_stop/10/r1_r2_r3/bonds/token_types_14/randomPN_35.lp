%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a0).
ptarc(p2,t0,a12).
ptarc(p3,t2,a7).
ptarcb(p3,t2,a1,a12).
ptarc(p4,t3,a0).
ptarc(p5,t4,a11).
ptarc(p6,t5,a1).
ptarc(p7,t6,a12).
ptarc(p8,t7,a11).
ptarc(p9,t8,a12).
tparc(t0,p9,a12).
tparc(t1,p4,a0).
tparc(t2,p7,a7).
tparcb(t2,p7,a1,a12).
tparc(t3,p2,a0).
tparc(t4,p8,a11).
tparc(t5,p5,a1).
tparc(t6,p1,a12).
tparc(t7,p3,a11).
tparc(t8,p6,a12).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a10,0).
holds(p0,a13,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p3,a7,0).
holds(p5,a11,0).
holdsbonds(p3,a1,a12,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
