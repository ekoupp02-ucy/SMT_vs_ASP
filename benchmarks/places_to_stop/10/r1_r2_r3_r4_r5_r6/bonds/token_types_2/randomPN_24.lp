%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a1).
ptarc(p2,t1,a1).
ptarc(p2,t1,a0).
ptarc(p2,t4,a1).
ptarc(p2,t4,a0).
ptarc(p3,t0,a0).
ptarc(p4,t3,a0).
ptarcb(p6,t5,a0,a1).
ptarc(p8,t6,a1).
ptarc(p9,t7,a1).
tparc(t0,p4,a0).
tparc(t1,p1,a0).
tparc(t1,p1,a1).
tparc(t2,p3,a1).
tparc(t3,p2,a0).
tparc(t4,p7,a1).
tparc(t4,p5,a0).
tparcb(t5,p7,a0,a1).
tparc(t6,p6,a1).
tparc(t7,p1,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holdsbonds(p6,a0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
