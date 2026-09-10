%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t3,a7).
ptarc(p0,t3,a2).
ptarcb(p0,t3,a3,a6).
ptarc(p0,t4,a4).
ptarc(p3,t1,a4).
ptarc(p3,t2,a0).
ptarc(p4,t5,a3).
ptarc(p4,t5,a4).
ptarc(p4,t5,a1).
ptarc(p4,t5,a2).
ptarcb(p5,t0,a1,a4).
ptarc(p6,t4,a7).
ptarc(p7,t6,a5).
ptarc(p8,t7,a7).
tparcb(t0,p2,a1,a4).
tparc(t1,p1,a4).
tparc(t2,p1,a0).
tparc(t3,p6,a7).
tparc(t3,p6,a2).
tparcb(t3,p6,a3,a6).
tparc(t4,p8,a7).
tparc(t4,p8,a4).
tparcb(t5,p9,a2,a4).
tparc(t5,p5,a1).
tparc(t5,p5,a3).
tparc(t6,p4,a5).
tparc(t7,p7,a7).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a2,0).
holds(p0,a7,0).
holds(p3,a0,0).
holds(p7,a5,0).
holdsbonds(p0,a3,a6,0).
holdsbonds(p5,a1,a4,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
