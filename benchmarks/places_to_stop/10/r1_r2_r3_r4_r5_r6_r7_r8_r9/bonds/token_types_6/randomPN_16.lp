%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t4,a3).
ptarc(p2,t2,a0).
ptarc(p3,t0,a5).
ptarc(p3,t0,a4).
ptarc(p3,t0,a2).
ptarc(p4,t5,a3).
ptarc(p5,t4,a2).
ptarc(p5,t4,a1).
ptarc(p5,t4,a4).
ptarc(p6,t4,a5).
ptarc(p6,t4,a0).
ptarcb(p6,t1,a0,a3).
ptarc(p8,t3,a2).
ptarc(p9,t6,a0).
tparc(t0,p1,a4).
tparc(t0,p1,a2).
tparc(t0,p7,a5).
tparcb(t1,p4,a0,a3).
tparc(t2,p9,a0).
tparc(t3,p2,a2).
tparc(t4,p1,a4).
tparc(t4,p1,a3).
tparc(t4,p5,a2).
tparc(t4,p5,a1).
tparc(t4,p6,a5).
tparc(t4,p7,a0).
tparc(t5,p8,a3).
tparc(t6,p3,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p3,a2,0).
holds(p3,a4,0).
holds(p3,a5,0).
holds(p5,a1,0).
holdsbonds(p6,a0,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
