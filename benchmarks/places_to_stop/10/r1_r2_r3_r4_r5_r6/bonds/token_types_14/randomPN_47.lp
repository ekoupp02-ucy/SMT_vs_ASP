%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarcb(p0,t1,a11,a4).
ptarc(p3,t2,a11).
ptarcb(p4,t0,a3,a8).
ptarc(p5,t3,a10).
ptarc(p5,t3,a0).
ptarc(p7,t4,a4).
ptarc(p8,t5,a10).
ptarc(p9,t4,a11).
tparcb(t0,p1,a3,a8).
tparcb(t1,p7,a11,a4).
tparc(t2,p4,a11).
tparc(t3,p6,a0).
tparc(t3,p8,a10).
tparc(t4,p3,a4).
tparc(t4,p3,a11).
tparc(t5,p2,a10).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a12,0).
holds(p0,a13,0).
holds(p0,a2,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a9,0).
holds(p5,a0,0).
holds(p5,a10,0).
holdsbonds(p0,a11,a4,0).
holdsbonds(p4,a3,a8,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
