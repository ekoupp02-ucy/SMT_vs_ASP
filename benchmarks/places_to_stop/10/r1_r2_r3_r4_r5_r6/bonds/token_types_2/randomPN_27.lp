%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a0).
ptarc(p2,t0,a0).
ptarcb(p3,t2,a0,a1).
ptarc(p4,t0,a1).
ptarc(p5,t4,a0).
ptarc(p6,t3,a0).
ptarc(p7,t4,a1).
ptarc(p8,t5,a0).
tparcb(t0,p1,a0,a1).
tparc(t1,p6,a0).
tparcb(t2,p4,a0,a1).
tparc(t3,p8,a0).
tparc(t4,p5,a0).
tparc(t4,p7,a1).
tparc(t5,p3,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p3,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
