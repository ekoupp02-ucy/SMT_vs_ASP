%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a11).
ptarc(p2,t3,a6).
ptarc(p3,t1,a11).
ptarc(p4,t0,a8).
ptarc(p5,t4,a7).
ptarc(p5,t5,a6).
ptarc(p6,t6,a4).
ptarcb(p6,t6,a2,a7).
ptarc(p7,t7,a6).
ptarc(p8,t3,a4).
ptarc(p9,t8,a11).
tparc(t0,p6,a8).
tparc(t1,p9,a11).
tparc(t2,p3,a11).
tparcb(t3,p7,a4,a6).
tparc(t4,p1,a7).
tparc(t5,p5,a6).
tparc(t6,p8,a4).
tparcb(t6,p8,a2,a7).
tparc(t7,p4,a6).
tparc(t8,p2,a11).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a10,0).
holds(p0,a11,0).
holds(p0,a3,0).
holds(p0,a5,0).
holds(p0,a9,0).
holds(p2,a6,0).
holds(p4,a8,0).
holds(p6,a4,0).
holdsbonds(p6,a2,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
