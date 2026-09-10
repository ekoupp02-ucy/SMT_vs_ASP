%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t7,a6).
ptarcb(p0,t7,a0,a8).
ptarc(p2,t3,a6).
ptarc(p3,t2,a6).
ptarc(p4,t0,a6).
ptarc(p5,t4,a11).
ptarc(p6,t5,a11).
ptarc(p7,t1,a11).
ptarc(p8,t6,a7).
ptarc(p9,t8,a0).
tparc(t0,p1,a6).
tparc(t1,p5,a11).
tparc(t2,p2,a6).
tparc(t3,p4,a6).
tparc(t4,p6,a11).
tparc(t5,p3,a11).
tparc(t6,p7,a7).
tparc(t7,p9,a6).
tparcb(t7,p9,a0,a8).
tparc(t8,p8,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a10,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a9,0).
holds(p5,a11,0).
holds(p8,a7,0).
holdsbonds(p0,a0,a8,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
