part of '../home_screen.dart';

class HeaderSection extends StatelessWidget {
  const HeaderSection({
    super.key,
    required this.capitalizedName,
  });

  final String capitalizedName;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Image.asset(
          MyImage.home,
          height: 280,
          fit: BoxFit.cover,
          width: double.infinity,
        ),
        SvgPicture.asset(MyImage.overlay, fit: BoxFit.cover),
        // Image.asset(
        //   MyImage.overlay,
        //   height: 280,
        //   fit: BoxFit.cover,
        //   width: double.infinity,
        // ),
        Positioned(
          top: 54,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                rawTextHome(
                  'Deliver to',
                  FontWeight.w400,
                  MyColors.slateBlack[200]!,
                  12,
                  0,
                ),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: MyColors.white,
                    borderRadius: BorderRadius.circular(100),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.home_rounded,
                        color: MyColors.freshGreen,
                      ),
                      SizedBox(width: 4),
                      // Ganti $name dengan $capitalizedName
                      rawTextHome(
                        '$capitalizedName’s Home',
                        FontWeight.w700,
                        MyColors.slateBlack,
                        16,
                        -0.18,
                      ),
                      SizedBox(width: 8),
                      Icon(
                        Icons.arrow_drop_down,
                        color: MyColors.freshGreen,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 28),
                rawTextHome(
                  'Pay Day\nShop Day',
                  FontWeight.w800,
                  MyColors.freshGreen[700]!,
                  32,
                  -0.34,
                ),
                SizedBox(height: 12),
                Row(
                  children: [
                    rawTextHome(
                      'Voucher\nUp to',
                      FontWeight.w100,
                      MyColors.freshGreen[700]!,
                      16,
                      -0.18,
                    ),
                    SizedBox(width: 16),
                    rawTextHome(
                      '75',
                      FontWeight.w800,
                      MyColors.freshGreen[700]!,
                      32,
                      -0.34,
                    ),
                    SizedBox(width: 0.5),
                    rawTextHome(
                      '%',
                      FontWeight.w100,
                      MyColors.freshGreen[700]!,
                      16,
                      -0.18,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}