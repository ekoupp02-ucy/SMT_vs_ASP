%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t4,a0).
ptarc(p2,t6,a7).
ptarc(p3,t1,a7).
ptarc(p4,t3,a7).
ptarcb(p4,t3,a5,a7).
ptarc(p5,t2,a6).
ptarc(p6,t5,a1).
ptarc(p7,t0,a6).
ptarc(p8,t7,a6).
ptarc(p9,t8,a1).
tparc(t0,p8,a6).
tparc(t1,p4,a7).
tparc(t2,p3,a6).
tparc(t3,p2,a7).
tparcb(t3,p2,a5,a7).
tparc(t4,p5,a0).
tparc(t5,p9,a1).
tparc(t6,p7,a7).
tparc(t7,p6,a6).
tparc(t8,p1,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p5,a6,0).
holds(p6,a1,0).
holdsbonds(p4,a5,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
