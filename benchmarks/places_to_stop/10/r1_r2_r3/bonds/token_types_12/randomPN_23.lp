%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a11).
ptarc(p2,t3,a11).
ptarc(p3,t2,a11).
ptarc(p4,t4,a11).
ptarc(p5,t0,a3).
ptarc(p6,t7,a3).
ptarc(p7,t6,a1).
ptarc(p8,t5,a1).
ptarcb(p8,t5,a5,a7).
ptarc(p9,t8,a11).
tparc(t0,p6,a3).
tparc(t1,p3,a11).
tparc(t2,p2,a11).
tparc(t3,p4,a11).
tparc(t4,p9,a11).
tparc(t5,p7,a1).
tparcb(t5,p7,a5,a7).
tparc(t6,p1,a1).
tparc(t7,p8,a3).
tparc(t8,p5,a11).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a10,0).
holds(p0,a11,0).
holds(p0,a2,0).
holds(p0,a4,0).
holds(p0,a6,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p5,a3,0).
holds(p7,a1,0).
holdsbonds(p8,a5,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
