%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a9).
ptarcb(p0,t2,a11,a4).
ptarc(p2,t5,a0).
ptarc(p3,t7,a11).
ptarc(p4,t3,a0).
ptarc(p5,t6,a11).
ptarc(p6,t0,a11).
ptarc(p7,t8,a11).
ptarc(p8,t1,a0).
ptarc(p9,t4,a0).
tparc(t0,p5,a11).
tparc(t1,p4,a0).
tparc(t2,p3,a9).
tparcb(t2,p3,a11,a4).
tparc(t3,p2,a0).
tparc(t4,p1,a0).
tparc(t5,p6,a0).
tparc(t6,p7,a11).
tparc(t7,p8,a11).
tparc(t8,p9,a11).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a10,0).
holds(p0,a12,0).
holds(p0,a13,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p2,a0,0).
holdsbonds(p0,a11,a4,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
