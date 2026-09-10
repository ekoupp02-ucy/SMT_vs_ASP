%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a3).
ptarc(p0,t3,a6).
ptarc(p0,t3,a8).
ptarc(p0,t6,a6).
ptarc(p2,t8,a0).
ptarcb(p3,t0,a7,a9).
ptarc(p4,t4,a0).
ptarc(p5,t7,a6).
ptarcb(p6,t5,a0,a8).
ptarc(p8,t2,a0).
ptarc(p8,t9,a8).
ptarc(p9,t8,a8).
tparcb(t0,p7,a7,a9).
tparc(t1,p5,a3).
tparc(t2,p4,a0).
tparc(t3,p9,a8).
tparc(t3,p2,a6).
tparc(t4,p3,a0).
tparcb(t5,p2,a0,a8).
tparc(t6,p5,a6).
tparc(t7,p6,a6).
tparcb(t8,p8,a0,a8).
tparc(t9,p4,a8).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a8,0).
holds(p2,a0,0).
holdsbonds(p3,a7,a9,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
