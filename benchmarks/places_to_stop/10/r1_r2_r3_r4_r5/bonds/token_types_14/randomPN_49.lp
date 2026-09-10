%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t5,a10).
ptarc(p2,t6,a12).
ptarc(p3,t2,a12).
ptarc(p4,t4,a11).
ptarcb(p5,t0,a5,a7).
ptarc(p7,t1,a4).
ptarc(p8,t3,a11).
ptarc(p9,t7,a4).
tparcb(t0,p1,a5,a7).
tparc(t1,p9,a4).
tparc(t2,p2,a12).
tparc(t3,p4,a11).
tparc(t4,p5,a11).
tparc(t5,p7,a10).
tparc(t6,p8,a12).
tparc(t7,p3,a4).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a10,0).
holds(p0,a13,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a6,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p2,a12,0).
holds(p4,a11,0).
holds(p7,a4,0).
holdsbonds(p5,a5,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
