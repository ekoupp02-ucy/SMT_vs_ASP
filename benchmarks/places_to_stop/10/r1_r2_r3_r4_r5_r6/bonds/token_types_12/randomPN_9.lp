%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a6).
ptarc(p2,t3,a11).
ptarc(p4,t2,a6).
ptarc(p5,t0,a2).
ptarc(p5,t0,a6).
ptarc(p5,t0,a8).
ptarc(p5,t0,a3).
ptarc(p6,t4,a11).
ptarc(p7,t5,a6).
ptarc(p8,t6,a8).
ptarcb(p8,t6,a3,a6).
ptarc(p9,t7,a6).
tparc(t0,p3,a3).
tparc(t0,p3,a2).
tparc(t0,p7,a6).
tparc(t0,p7,a8).
tparc(t1,p4,a6).
tparc(t2,p9,a6).
tparc(t3,p5,a11).
tparc(t4,p1,a11).
tparc(t5,p8,a6).
tparc(t6,p6,a8).
tparcb(t6,p6,a3,a6).
tparc(t7,p2,a6).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a10,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a7,0).
holds(p0,a9,0).
holds(p2,a11,0).
holds(p5,a2,0).
holds(p5,a8,0).
holdsbonds(p8,a3,a6,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
