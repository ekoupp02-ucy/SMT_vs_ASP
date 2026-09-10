%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t8,a12).
ptarc(p2,t5,a11).
ptarc(p2,t9,a11).
ptarc(p3,t6,a2).
ptarc(p3,t7,a6).
ptarc(p4,t2,a11).
ptarc(p4,t4,a1).
ptarcb(p5,t3,a1,a11).
ptarcb(p7,t1,a1,a11).
ptarcb(p8,t0,a2,a3).
ptarc(p9,t10,a2).
tparcb(t0,p3,a2,a3).
tparcb(t1,p5,a1,a11).
tparc(t2,p2,a11).
tparcb(t3,p4,a1,a11).
tparc(t4,p2,a1).
tparc(t5,p2,a11).
tparc(t6,p9,a2).
tparc(t7,p3,a6).
tparc(t8,p7,a12).
tparc(t9,p8,a11).
tparc(t10,p3,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a10,0).
holds(p0,a12,0).
holds(p0,a13,0).
holds(p0,a14,0).
holds(p0,a15,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p3,a6,0).
holdsbonds(p5,a1,a11,0).
holdsbonds(p8,a2,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
