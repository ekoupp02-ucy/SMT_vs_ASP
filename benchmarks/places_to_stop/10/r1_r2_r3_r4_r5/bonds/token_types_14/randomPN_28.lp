%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t4,a8).
ptarc(p3,t3,a6).
ptarc(p3,t6,a7).
ptarc(p4,t8,a6).
ptarc(p5,t0,a12).
ptarcb(p5,t0,a6,a7).
ptarc(p6,t1,a11).
ptarc(p7,t5,a6).
ptarc(p8,t7,a11).
ptarc(p9,t2,a6).
tparcb(t0,p1,a6,a7).
tparcb(t0,p1,a12,a6).
tparc(t1,p8,a11).
tparc(t2,p7,a6).
tparc(t3,p5,a6).
tparc(t4,p6,a8).
tparc(t5,p2,a6).
tparc(t6,p5,a7).
tparc(t7,p3,a11).
tparc(t8,p9,a6).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a10,0).
holds(p0,a13,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p5,a12,0).
holds(p6,a11,0).
holdsbonds(p5,a6,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
