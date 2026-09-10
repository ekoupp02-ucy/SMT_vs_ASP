%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t6,a4).
ptarc(p2,t2,a9).
ptarcb(p2,t2,a11,a7).
ptarc(p3,t0,a8).
ptarc(p4,t3,a8).
ptarc(p5,t4,a9).
ptarc(p5,t7,a11).
ptarc(p6,t5,a8).
ptarc(p7,t1,a8).
ptarc(p8,t4,a7).
ptarc(p9,t8,a9).
tparc(t0,p1,a8).
tparc(t1,p4,a8).
tparc(t2,p5,a9).
tparcb(t2,p5,a11,a7).
tparc(t3,p6,a8).
tparcb(t4,p9,a7,a9).
tparc(t5,p2,a8).
tparc(t6,p7,a4).
tparc(t7,p5,a11).
tparc(t8,p3,a9).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a10,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p2,a9,0).
holds(p3,a8,0).
holdsbonds(p2,a11,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
