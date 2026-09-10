%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a3).
ptarcb(p0,t1,a1,a2).
ptarc(p0,t3,a2).
ptarc(p0,t3,a3).
ptarcb(p0,t3,a0,a1).
ptarc(p0,t4,a0).
ptarc(p0,t4,a3).
ptarc(p0,t4,a1).
ptarcb(p3,t7,a0,a1).
ptarc(p5,t2,a3).
ptarc(p5,t8,a3).
ptarc(p6,t6,a0).
ptarc(p7,t0,a1).
ptarc(p7,t0,a2).
ptarc(p7,t0,a3).
ptarc(p7,t0,a0).
ptarc(p8,t5,a0).
tparc(t0,p4,a2).
tparc(t0,p5,a3).
tparcb(t0,p1,a0,a1).
tparc(t1,p9,a3).
tparcb(t1,p9,a1,a2).
tparc(t2,p2,a3).
tparc(t3,p3,a3).
tparcb(t3,p3,a0,a1).
tparc(t3,p9,a2).
tparc(t4,p3,a0).
tparc(t4,p3,a1).
tparc(t4,p9,a3).
tparc(t5,p6,a0).
tparc(t6,p7,a0).
tparcb(t7,p8,a0,a1).
tparc(t8,p2,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a3,0).
holdsbonds(p0,a1,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
