%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t8,a0).
ptarc(p2,t1,a7).
ptarc(p3,t4,a6).
ptarc(p4,t3,a4).
ptarcb(p4,t3,a1,a7).
ptarc(p5,t0,a6).
ptarc(p6,t5,a6).
ptarc(p7,t7,a6).
ptarc(p8,t6,a1).
ptarc(p9,t2,a6).
tparc(t0,p6,a6).
tparc(t1,p1,a7).
tparc(t2,p3,a6).
tparc(t3,p2,a4).
tparcb(t3,p2,a1,a7).
tparc(t4,p5,a6).
tparc(t5,p7,a6).
tparc(t6,p4,a1).
tparc(t7,p8,a6).
tparc(t8,p9,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a5,0).
holds(p3,a6,0).
holds(p4,a4,0).
holdsbonds(p4,a1,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
