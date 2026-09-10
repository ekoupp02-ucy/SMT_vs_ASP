%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a7).
ptarc(p0,t0,a3).
ptarcb(p0,t7,a4,a7).
ptarc(p2,t1,a0).
ptarc(p2,t1,a5).
ptarcb(p2,t8,a0,a5).
ptarc(p3,t0,a1).
ptarc(p4,t3,a6).
ptarc(p5,t4,a1).
ptarc(p6,t5,a6).
ptarc(p7,t6,a7).
ptarc(p9,t0,a0).
tparc(t0,p2,a1).
tparc(t0,p2,a3).
tparc(t0,p2,a0).
tparc(t1,p1,a0).
tparc(t1,p8,a5).
tparc(t2,p7,a7).
tparc(t3,p6,a6).
tparc(t4,p4,a1).
tparc(t5,p3,a6).
tparc(t6,p5,a7).
tparcb(t7,p8,a4,a7).
tparcb(t8,p9,a0,a5).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a2,0).
holds(p0,a3,0).
holds(p3,a1,0).
holds(p4,a6,0).
holdsbonds(p0,a4,a7,0).
holdsbonds(p2,a0,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
