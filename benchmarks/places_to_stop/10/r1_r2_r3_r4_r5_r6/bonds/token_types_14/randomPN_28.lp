%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarcb(p0,t1,a1,a4).
ptarc(p2,t2,a12).
ptarc(p2,t5,a11).
ptarc(p3,t3,a12).
ptarc(p4,t0,a11).
ptarc(p5,t2,a4).
ptarc(p6,t4,a12).
ptarc(p7,t6,a11).
ptarc(p8,t7,a6).
ptarc(p8,t8,a5).
ptarc(p9,t9,a11).
tparc(t0,p9,a11).
tparcb(t1,p7,a1,a4).
tparcb(t2,p3,a12,a4).
tparc(t3,p6,a12).
tparc(t4,p4,a12).
tparc(t5,p7,a11).
tparc(t6,p2,a11).
tparc(t7,p1,a6).
tparc(t8,p1,a5).
tparc(t9,p8,a11).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a10,0).
holds(p0,a13,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p2,a11,0).
holds(p2,a12,0).
holds(p8,a5,0).
holds(p8,a6,0).
holdsbonds(p0,a1,a4,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
