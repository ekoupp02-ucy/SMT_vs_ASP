%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a1).
ptarc(p4,t2,a0).
ptarcb(p4,t2,a0,a1).
ptarc(p5,t0,a1).
ptarc(p5,t0,a0).
ptarc(p6,t3,a0).
ptarc(p7,t4,a0).
ptarc(p8,t5,a1).
ptarc(p9,t6,a0).
tparcb(t0,p2,a0,a1).
tparc(t1,p8,a1).
tparc(t2,p6,a0).
tparcb(t2,p6,a0,a1).
tparc(t3,p5,a0).
tparc(t4,p3,a0).
tparc(t5,p4,a1).
tparc(t6,p1,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p4,a0,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
