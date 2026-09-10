%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t6,a13).
ptarc(p2,t2,a11).
ptarc(p3,t1,a11).
ptarc(p4,t3,a2).
ptarc(p5,t4,a11).
ptarcb(p5,t4,a2,a6).
ptarc(p6,t5,a11).
ptarc(p7,t0,a2).
ptarc(p8,t7,a11).
ptarc(p9,t8,a13).
tparc(t0,p4,a2).
tparc(t1,p1,a11).
tparc(t2,p8,a11).
tparc(t3,p5,a2).
tparc(t4,p2,a11).
tparcb(t4,p2,a2,a6).
tparc(t5,p3,a11).
tparc(t6,p9,a13).
tparc(t7,p6,a11).
tparc(t8,p7,a13).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a10,0).
holds(p0,a12,0).
holds(p0,a13,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p2,a11,0).
holdsbonds(p5,a2,a6,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
