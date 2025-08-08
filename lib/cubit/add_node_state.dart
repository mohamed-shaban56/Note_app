abstract class AddNodeState {}

class AddNodeInitial extends AddNodeState {}

class AddNodeSccessful extends AddNodeState {}

class AddNodeLoading extends AddNodeState {}

class AddNodeFailure extends AddNodeState {
  String errorMessege;
  AddNodeFailure({required this.errorMessege});
}
