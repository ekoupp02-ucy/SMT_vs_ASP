%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t5,a7).
ptarc(p2,t8,a1).
ptarc(p3,t2,a1).
ptarc(p4,t3,a1).
ptarcb(p4,t3,a2,a6).
ptarc(p5,t4,a1).
ptarc(p6,t7,a7).
ptarc(p7,t6,a7).
ptarc(p8,t0,a1).
ptarc(p9,t1,a1).
tparc(t0,p3,a1).
tparc(t1,p1,a1).
tparc(t2,p4,a1).
tparc(t3,p5,a1).
tparcb(t3,p5,a2,a6).
tparc(t4,p2,a1).
tparc(t5,p7,a7).
tparc(t6,p6,a7).
tparc(t7,p8,a7).
tparc(t8,p9,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a7,0).
holds(p2,a1,0).
holdsbonds(p4,a2,a6,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
