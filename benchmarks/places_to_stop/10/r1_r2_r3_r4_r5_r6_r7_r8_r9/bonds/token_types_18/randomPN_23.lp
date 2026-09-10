%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t6,a15).
ptarcb(p3,t2,a12,a8).
ptarcb(p4,t0,a1,a6).
ptarc(p5,t3,a3).
ptarc(p6,t5,a12).
ptarc(p7,t4,a16).
ptarc(p8,t1,a3).
ptarc(p8,t1,a12).
tparcb(t0,p1,a1,a6).
tparc(t1,p5,a3).
tparc(t1,p6,a12).
tparcb(t2,p4,a12,a8).
tparc(t3,p2,a3).
tparc(t4,p3,a16).
tparc(t5,p7,a12).
tparc(t6,p8,a15).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a10,0).
holds(p0,a11,0).
holds(p0,a13,0).
holds(p0,a14,0).
holds(p0,a15,0).
holds(p0,a17,0).
holds(p0,a2,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a7,0).
holds(p0,a9,0).
holds(p5,a3,0).
holds(p7,a16,0).
holdsbonds(p3,a12,a8,0).
holdsbonds(p4,a1,a6,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
