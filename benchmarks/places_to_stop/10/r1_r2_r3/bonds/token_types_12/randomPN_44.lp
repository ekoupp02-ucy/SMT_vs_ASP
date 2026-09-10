%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a0).
ptarcb(p0,t1,a0,a1).
ptarc(p2,t3,a0).
ptarc(p3,t2,a0).
ptarc(p4,t0,a11).
ptarc(p5,t6,a11).
ptarc(p6,t5,a11).
ptarc(p7,t7,a11).
ptarc(p8,t4,a5).
ptarc(p9,t8,a0).
tparc(t0,p6,a11).
tparc(t1,p3,a0).
tparcb(t1,p3,a0,a1).
tparc(t2,p9,a0).
tparc(t3,p4,a0).
tparc(t4,p1,a5).
tparc(t5,p5,a11).
tparc(t6,p7,a11).
tparc(t7,p8,a11).
tparc(t8,p2,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a10,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p4,a11,0).
holds(p8,a5,0).
holdsbonds(p0,a0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
