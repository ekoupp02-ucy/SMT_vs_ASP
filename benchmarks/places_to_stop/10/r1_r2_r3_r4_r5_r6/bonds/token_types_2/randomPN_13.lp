%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t0,a0).
ptarc(p0,t0,a1).
ptarc(p0,t4,a1).
ptarc(p0,t7,a1).
ptarcb(p3,t3,a0,a1).
ptarc(p5,t2,a1).
ptarc(p6,t8,a1).
ptarc(p7,t6,a0).
ptarc(p8,t5,a0).
ptarc(p8,t5,a1).
ptarcb(p9,t1,a0,a1).
tparc(t0,p1,a0).
tparc(t0,p4,a1).
tparcb(t1,p4,a0,a1).
tparc(t2,p2,a1).
tparcb(t3,p5,a0,a1).
tparc(t4,p6,a1).
tparcb(t5,p1,a0,a1).
tparc(t6,p3,a0).
tparc(t7,p8,a1).
tparc(t8,p9,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
