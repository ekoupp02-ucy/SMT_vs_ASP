%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a1).
ptarc(p3,t3,a1).
ptarc(p4,t2,a1).
ptarc(p4,t2,a0).
ptarcb(p5,t0,a0,a1).
ptarc(p6,t4,a0).
ptarc(p6,t4,a1).
ptarc(p7,t5,a1).
ptarc(p8,t6,a0).
ptarc(p9,t3,a0).
tparcb(t0,p1,a0,a1).
tparc(t1,p6,a1).
tparc(t2,p7,a1).
tparc(t2,p6,a0).
tparcb(t3,p5,a0,a1).
tparc(t4,p8,a0).
tparc(t4,p3,a1).
tparc(t5,p2,a1).
tparc(t6,p9,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p4,a0,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
