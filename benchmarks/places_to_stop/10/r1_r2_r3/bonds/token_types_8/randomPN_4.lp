%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t8,a2).
ptarc(p2,t2,a4).
ptarcb(p2,t2,a5,a6).
ptarc(p3,t3,a6).
ptarc(p4,t5,a3).
ptarc(p5,t4,a7).
ptarc(p6,t1,a5).
ptarc(p7,t6,a0).
ptarc(p8,t7,a6).
ptarc(p9,t0,a0).
tparc(t0,p7,a0).
tparc(t1,p1,a5).
tparc(t2,p3,a4).
tparcb(t2,p3,a5,a6).
tparc(t3,p8,a6).
tparc(t4,p2,a7).
tparc(t5,p6,a3).
tparc(t6,p5,a0).
tparc(t7,p4,a6).
tparc(t8,p9,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a2,0).
holds(p2,a4,0).
holds(p4,a3,0).
holds(p5,a7,0).
holds(p7,a0,0).
holdsbonds(p2,a5,a6,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
