%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t0,a11).
ptarcb(p0,t0,a10,a4).
ptarc(p0,t6,a0).
ptarc(p2,t1,a7).
ptarc(p2,t7,a6).
ptarc(p3,t1,a11).
ptarc(p5,t2,a6).
ptarc(p6,t5,a6).
ptarc(p7,t1,a4).
ptarc(p8,t4,a9).
ptarc(p9,t3,a8).
ptarc(p9,t3,a2).
tparc(t0,p3,a11).
tparcb(t0,p7,a10,a4).
tparc(t1,p1,a11).
tparcb(t1,p4,a4,a7).
tparc(t2,p6,a6).
tparc(t3,p1,a2).
tparc(t3,p4,a8).
tparc(t4,p5,a9).
tparc(t5,p2,a6).
tparc(t6,p8,a0).
tparc(t7,p9,a6).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a11,0).
holds(p0,a3,0).
holds(p0,a5,0).
holds(p2,a6,0).
holds(p2,a7,0).
holds(p8,a9,0).
holds(p9,a2,0).
holds(p9,a8,0).
holdsbonds(p0,a10,a4,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
