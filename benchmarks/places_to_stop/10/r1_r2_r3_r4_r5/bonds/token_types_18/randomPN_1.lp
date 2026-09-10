%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a1).
ptarc(p0,t1,a0).
ptarc(p2,t6,a12).
ptarc(p3,t2,a1).
ptarc(p4,t3,a12).
ptarc(p5,t4,a1).
ptarcb(p7,t5,a0,a1).
ptarc(p8,t0,a12).
ptarc(p9,t7,a1).
tparc(t0,p1,a12).
tparc(t1,p6,a1).
tparc(t1,p7,a0).
tparc(t2,p5,a1).
tparc(t3,p2,a12).
tparc(t4,p4,a1).
tparcb(t5,p9,a0,a1).
tparc(t6,p8,a12).
tparc(t7,p3,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a10,0).
holds(p0,a11,0).
holds(p0,a13,0).
holds(p0,a14,0).
holds(p0,a15,0).
holds(p0,a16,0).
holds(p0,a17,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p2,a12,0).
holdsbonds(p7,a0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
