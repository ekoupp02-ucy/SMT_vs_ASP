%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a0).
ptarc(p3,t0,a2).
ptarcb(p3,t0,a0,a4).
ptarc(p3,t3,a1).
ptarc(p3,t3,a2).
ptarcb(p3,t3,a0,a3).
ptarc(p4,t5,a0).
ptarc(p5,t4,a0).
ptarc(p6,t2,a4).
ptarc(p7,t7,a4).
ptarc(p9,t6,a3).
ptarc(p9,t6,a1).
ptarc(p9,t6,a0).
ptarc(p9,t6,a4).
tparc(t0,p7,a2).
tparcb(t0,p7,a0,a4).
tparc(t1,p5,a0).
tparc(t2,p3,a4).
tparc(t3,p1,a2).
tparc(t3,p2,a1).
tparcb(t3,p2,a0,a3).
tparc(t4,p4,a0).
tparc(t5,p6,a0).
tparcb(t6,p1,a3,a4).
tparc(t6,p8,a1).
tparc(t6,p8,a0).
tparc(t7,p9,a4).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a5,0).
holds(p3,a1,0).
holds(p3,a2,0).
holdsbonds(p3,a0,a3,0).
holdsbonds(p3,a0,a4,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
