%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a11).
ptarc(p4,t5,a11).
ptarc(p5,t2,a4).
ptarc(p5,t4,a8).
ptarc(p5,t7,a6).
ptarc(p6,t8,a4).
ptarc(p7,t3,a4).
ptarc(p8,t6,a8).
ptarc(p9,t0,a8).
ptarc(p9,t0,a0).
ptarcb(p9,t0,a11,a4).
tparc(t0,p3,a0).
tparcb(t0,p3,a11,a4).
tparc(t0,p8,a8).
tparc(t1,p4,a11).
tparc(t2,p1,a4).
tparc(t3,p6,a4).
tparc(t4,p5,a8).
tparc(t5,p7,a11).
tparc(t6,p2,a8).
tparc(t7,p1,a6).
tparc(t8,p9,a4).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a10,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a5,0).
holds(p0,a7,0).
holds(p0,a9,0).
holds(p5,a6,0).
holds(p5,a8,0).
holds(p9,a0,0).
holdsbonds(p9,a11,a4,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
