%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a1).
ptarcb(p2,t2,a0,a1).
ptarc(p2,t3,a1).
ptarc(p2,t3,a0).
ptarc(p3,t7,a1).
ptarc(p4,t4,a1).
ptarc(p5,t0,a1).
ptarc(p7,t5,a1).
ptarc(p8,t6,a1).
ptarc(p9,t0,a0).
tparc(t0,p1,a0).
tparc(t0,p8,a1).
tparc(t1,p4,a1).
tparcb(t2,p1,a0,a1).
tparc(t3,p5,a1).
tparc(t3,p5,a0).
tparc(t4,p2,a1).
tparc(t5,p3,a1).
tparc(t6,p6,a1).
tparc(t7,p9,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holdsbonds(p2,a0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
