%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t8,a5).
ptarc(p2,t4,a2).
ptarc(p3,t5,a6).
ptarc(p4,t1,a2).
ptarc(p5,t2,a6).
ptarc(p6,t0,a1).
ptarc(p7,t6,a5).
ptarc(p8,t7,a1).
ptarc(p9,t3,a1).
ptarcb(p9,t3,a6,a7).
tparc(t0,p8,a1).
tparc(t1,p2,a2).
tparc(t2,p3,a6).
tparc(t3,p4,a1).
tparcb(t3,p4,a6,a7).
tparc(t4,p5,a2).
tparc(t5,p6,a6).
tparc(t6,p1,a5).
tparc(t7,p7,a1).
tparc(t8,p9,a5).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p2,a2,0).
holds(p6,a1,0).
holdsbonds(p9,a6,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
