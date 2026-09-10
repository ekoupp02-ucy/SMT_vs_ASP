%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t6,a7).
ptarc(p2,t4,a6).
ptarc(p3,t2,a11).
ptarc(p4,t3,a10).
ptarc(p5,t1,a12).
ptarcb(p5,t1,a13,a9).
ptarc(p6,t5,a5).
ptarc(p7,t0,a5).
ptarc(p8,t7,a7).
ptarc(p9,t8,a11).
tparc(t0,p6,a5).
tparc(t1,p1,a12).
tparcb(t1,p1,a13,a9).
tparc(t2,p9,a11).
tparc(t3,p3,a10).
tparc(t4,p5,a6).
tparc(t5,p4,a5).
tparc(t6,p8,a7).
tparc(t7,p7,a7).
tparc(t8,p2,a11).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p2,a6,0).
holds(p3,a11,0).
holds(p4,a10,0).
holds(p5,a12,0).
holds(p6,a5,0).
holdsbonds(p5,a13,a9,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
