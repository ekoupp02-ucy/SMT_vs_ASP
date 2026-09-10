%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t3,a4).
ptarc(p3,t5,a1).
ptarc(p4,t0,a0).
ptarc(p4,t0,a4).
ptarc(p4,t0,a2).
ptarc(p4,t0,a3).
ptarcb(p4,t0,a1,a7).
ptarc(p4,t4,a6).
ptarc(p4,t4,a1).
ptarc(p4,t4,a3).
ptarc(p4,t4,a7).
ptarcb(p4,t4,a0,a2).
ptarc(p5,t1,a1).
ptarc(p8,t2,a6).
ptarc(p9,t6,a0).
tparcb(t0,p1,a1,a7).
tparcb(t0,p1,a1,a3).
tparc(t0,p9,a0).
tparc(t0,p6,a2).
tparc(t0,p7,a4).
tparc(t1,p3,a1).
tparc(t2,p4,a6).
tparc(t3,p5,a4).
tparc(t4,p1,a1).
tparc(t4,p2,a6).
tparcb(t4,p2,a0,a2).
tparc(t4,p6,a7).
tparc(t4,p7,a3).
tparc(t5,p8,a1).
tparc(t6,p2,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a4,0).
holds(p0,a5,0).
holds(p4,a3,0).
holds(p4,a6,0).
holdsbonds(p4,a0,a2,0).
holdsbonds(p4,a1,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
