%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a0).
ptarc(p2,t2,a1).
ptarc(p3,t4,a1).
ptarc(p3,t5,a1).
ptarc(p4,t3,a0).
ptarc(p5,t0,a0).
ptarcb(p5,t0,a1,a3).
ptarc(p6,t6,a0).
ptarcb(p7,t7,a0,a3).
tparcb(t0,p7,a1,a3).
tparcb(t0,p7,a0,a3).
tparc(t1,p4,a0).
tparc(t2,p3,a1).
tparc(t3,p6,a0).
tparc(t4,p3,a1).
tparc(t5,p5,a1).
tparc(t6,p2,a0).
tparcb(t7,p1,a0,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a2,0).
holdsbonds(p5,a1,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
