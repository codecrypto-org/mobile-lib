import 'package:hd_wallet_kit/hd_wallet_kit.dart';
import 'package:hd_wallet_kit/utils.dart';
import 'package:hashlib/hashlib.dart';
import 'package:secp256k1/secp256k1.dart';
import 'package:ed25519_edwards/ed25519_edwards.dart' as ed;
import 'package:solana/solana.dart';

main() async {
  final mnemonic = Mnemonic.generate();

  print('Generated mnemonic: ${mnemonic.join(' ')}');

  List<String> words = [
    "test",
    "test",
    "test",
    "test",
    "test",
    "test",
    "test",
    "test",
    "test",
    "test",
    "test",
    "junk",
  ];
  // bip 39
  final seed = Mnemonic.toSeed(words);
  print('Mnemonic to seed: ${uint8ListToHexString(seed)}');
  // Convert the given hex string to a Uint8List
  //String hexString =
  //    'f369971fae8950bace9d8d35b7ddc0eb0306441ebc05030d2bd276c3671c6645eb02c42601285a717ef8a3a8cc56b6ed108e52555850e217178be405d1c6e7ab';
  //final uint8List = hexStringToUint8List(hexString);
  //print('Uint8List: $uint8List');
  final hdWallet = HDWallet.fromSeed(seed: seed);
  //final rootKey = hdWallet.deriveKeyByPath(path: 'm');

  //final hmac = hmacSha512(utf8.encode("Bitcoin seed"), seed);
  //print('HMAC: ${uint8ListToHexString(hmac)}');

  for (int i = 0; i < 10; i++) {
    final bip44Key = hdWallet.deriveKeyByPath(path: "m/44'/60'/0'/0/$i");
    var pk1 = PrivateKey.fromHex(bip44Key.privKey?.toRadixString(16) ?? '');
    final x = pk1.publicKey.X.toRadixString(16);
    final y = pk1.publicKey.Y.toRadixString(16);
    final hash = keccak256.convert(hexStringToUint8List('$x$y')).hex();
    final address = hash.substring(hash.length - 40);
    print('address: $address');
    String derivationPathForAccount0 = "m/44'/501'/$i'/0'";
    final bip44KeySolana = hdWallet.deriveKeyByPath(
      path: derivationPathForAccount0,
    );

    // final solanaPrivateKey = ed.PrivateKey(
    //   hexStringToUint8List(bip44KeySolana.privKey?.toRadixString(16) ?? ''),
    // );
    // final solanaPublicKey = ed.PublicKey(solanaPrivateKey.bytes);

    // print('solanaKeypair: ${solanaPrivateKey.bytes}');
    // print('solanaPublicKey: ${solanaPublicKey.bytes}');
  }
}
