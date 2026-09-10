%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a2).
ptarc(p0,t1,a0).
ptarc(p2,t0,a2).
ptarc(p3,t0,a0).
ptarc(p4,t2,a1).
ptarc(p4,t2,a3).
ptarcb(p4,t2,a0,a2).
ptarc(p4,t5,a1).
ptarc(p5,t4,a0).
ptarc(p7,t3,a2).
ptarc(p9,t6,a3).
tparc(t0,p5,a0).
tparc(t0,p5,a2).
tparc(t1,p2,a2).
tparc(t1,p3,a0).
tparc(t2,p8,a1).
tparcb(t2,p8,a0,a2).
tparc(t2,p9,a3).
tparc(t3,p5,a2).
tparc(t4,p4,a0).
tparc(t5,p7,a1).
tparc(t6,p6,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p4,a1,0).
holds(p4,a3,0).
holdsbonds(p4,a0,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
