%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarcb(p0,t0,a1,a6).
ptarc(p0,t3,a13).
ptarcb(p0,t3,a14,a6).
ptarcb(p2,t1,a16,a5).
ptarc(p4,t5,a3).
ptarc(p5,t4,a6).
ptarc(p6,t2,a6).
ptarc(p7,t6,a1).
ptarc(p8,t7,a6).
tparcb(t0,p7,a1,a6).
tparcb(t1,p9,a16,a5).
tparc(t2,p2,a6).
tparc(t3,p5,a13).
tparcb(t3,p7,a14,a6).
tparc(t4,p8,a6).
tparc(t5,p6,a3).
tparc(t6,p4,a1).
tparc(t7,p3,a6).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a10,0).
holds(p0,a11,0).
holds(p0,a12,0).
holds(p0,a13,0).
holds(p0,a15,0).
holds(p0,a17,0).
holds(p0,a2,0).
holds(p0,a4,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p4,a3,0).
holdsbonds(p0,a1,a6,0).
holdsbonds(p0,a14,a6,0).
holdsbonds(p2,a16,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
