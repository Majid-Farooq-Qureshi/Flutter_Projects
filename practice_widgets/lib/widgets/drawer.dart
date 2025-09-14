import 'package:flutter/material.dart';


class DrawerWidget extends StatefulWidget {
  const DrawerWidget({super.key});

  @override
  State<DrawerWidget> createState() => _DrawerWidgetState();
  
}

class _DrawerWidgetState extends State<DrawerWidget> {
  List<String> gods = ['Baldur','Freya','Thor','Mimir','Magni'];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Drawer Widget",
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: const Color.fromARGB(255, 108, 90, 207),
        ),
        drawer:  Drawer(
          width: 500,
          child: ListView(
            children:  [
              DrawerHeader(child: Container(
                child: const Row(
                  children: [
                    CircleAvatar(
                      radius: 45,
                      backgroundImage: 
                        NetworkImage('data:image/jpeg;base64,/9j/4AAQSkZJRgABAQAAAQABAAD/2wCEAAkGBxITEhUSExMWFhUVFRgWFRUWFhgVFRUVFRUXFhUXFRUYHSggGBolHRcVIjEhJSkrLi4uFx8zODMtNygtLisBCgoKDg0OGxAQGi0dHSItLS0tLS0tLS0tLS0tLS0rLS0tLSstLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLf/AABEIALEBHAMBIgACEQEDEQH/xAAcAAACAgMBAQAAAAAAAAAAAAADBAIFAAEGBwj/xAA/EAABAwIEAwYEAwUHBQEAAAABAAIRAyEEEjFBBVFhBhMicYGRMqGxwVLR8BQzQuHxBxYjYnKCwhVDc6KyNP/EABkBAQEBAQEBAAAAAAAAAAAAAAABAgMEBf/EACARAQEBAAIDAAIDAAAAAAAAAAABEQIhAzFBBFESMmH/2gAMAwEAAhEDEQA/AO3w89B5JlV2FnZWDEGmpimly5MU4hAzTCM1QoUidAiuYWmCEGwiMUIUwgICtPKjKg5yAjSpyl2PRQUBAUQFAYUUFASVIFDBWOqACSYQFW5VPiOPU2mB4kD+8Q/Cgv1ErnP740G1O7qBzJEh/wATPWLj2V/Sqtc0OaQ5pEggyCOhRbLO01orFooiDkF5RXID0C9VKGqQYTb0rVpkoInEbILqhdZbfRUsOzdAhiMTTpuio9oMTB5c4Cm+tSDyzOMw1bN/69Erxfh9f/FfRqAGoGyDOYFmzHaAEbHmoO4TU+DvP8PvO8Fj3pOoBfOk76xZAx+30iHQ9vgBLr/CBrPsVWHjbizvRh391Eh0tzln4xS1iLxrGykeFP7vJUdnApvpgNEEipZznFzrnloueqUcSGlxw7zV/d94H0yCAzJ3opl3xRtMTus8q7+Ljxs7z39udOp/aGkAgggxBG86e6G2sDoZm/tYqvbwsFgDS9kMY1jSbsLBlk5SQSRA90Spg3ZmuDgHNdG8GnEZSJud55rTjffRulXa6Q1wMaxtab+4RFWcLwVWk+7s7XDxEky0iYidQZVoUQ1hIixlHeTskMGU81yCDCnKHXRKv1R6LkFrh8QWaGQiVa5frskaRRmuQGBRGiUEFFbYIIkwoF6yoUJBMORmuSjXIwcgOxyKClGPujtcgJUqhoLiYA1XGcX46XuyizZT/a/iBY1rBvc/Qff2XDYjE+McoUqyLcVSd4Ux5ylKFSQB+vVPU29FFxRcbrEvaOTfqVc9heKupOcCT3ZiW6gOn4m8lT8WA7wnkI/P5pngngaJ/iJKzP7O968ePWGuBEjQ3CwlUfZfHZ2OYTdht5GfyKuHOXR56x5S9Qqb3ID3IiDihOKk8odQjb2QQcVgKE96k14QTcg1CiEoNQoFqxKSeU7iX8vVJboNZVp4HNZUBQTZAZhUiUAOW86CGFxBCsKb3HoqvDiOqcdVMWQMscmqTlVsrJmlWQW1F8IwckqLrwjsegaaUXMlWuRMyCTihPqLbnIFQoMFRFFRI50Sm5AyyomWPVY2pdB47iqjMLWfS/eNpuc2dy0THrBQVPbR/j/2gff7rkKlImNedtbprFcYOJfEyQ0eZAcRJ+Q6xO6XxHaHD0z3Ti4OEZi0SAY3UvpqdXDmHbUbH+G4g7i/yTr+J90CSDbQHcnS6o8L2sp57OzM2ufmNv5qz4k7D1qZIMOAzAyYERrG11jf06zjPqsxWMLnQBJ/UldBTwxaGgwIG2x3+a4r/qgpjIfCRawv1E/dXlHtfh8gL3Fzp8QaJ9VOF77dfNxyR2fYZ57yqP8AKD/7LrnleRP4+aLahou/etBa7SRcsHMAkif9Mbr1DBF3dU85l3dszHm7KMx95XSPNyn0Z7kB71t7kGpY81WGnOQ3lbcUJ5QDcVJhQy5Y16CT6qBUqLTzKE5AOpU6oBcjPCA4IJh0oLislQJQYSsBUZWkCwxUFMtxYi6q2uHO6I0oLCnUTbKloj1VXTdCYpOKC0pki6apV0iyucmTaZ6qTHQguKVQI+dVmGqXTmZARzwlatQKb3JSs5BmdE78JJzlMVQAgL3iI52Zjm/iaR7iEgaima+Vj3SAWtLgCYBjadkHl3AWd1iMRSDicrAL83uzKt4vgKkl2Y5SZ5ZjyJ1CDwbiTnYirUqHxVZJ2Ek5rDkrOrxYtGUgEE3Wfjf1zj+Gk3b4HC8lxM9IXXdh+C1KrHl9UiGluWAbEdUOrVo5M+XKBsBdWvZfECKxALZbcEXCiz247F8IrZ394/wt3nLmGgvB2hS4Pw8OrMaxxaNDeQ49bQBrou4oYilVeabm3y7izxofNUjqYZVLIgNMk82tII97e6zf8dOPGXdG4lgA+thaMmZcBB1c0ggR/uK9teYtyXz5juMOGOw9Vh/dVGuA5kubIPoPmvfKlSRPO63HHlWxRc6SBoliU/hMcGNIjVV7jeVplolBqORHFLPcg04qOZQcVgKCDnrC8KNYdEBr9UE3vQXuWiZUCN0GKLlheokoNhaWlIOQUTCmWFCdCnTQMMcmaZSrCjsQPNER1U2vSrCihyB7DvTzHEqrouTtJ5GiAtSUrVTD3TdL14sQgA4qJKm4KDggiHKs7T3wla8DIST/AJRc/IFUnaztk3DHJTh9QTmaf4bWJ56z6Fcvj+3xrYerQq0xmqANDmmABo/Wfbqg5jDVb8lZUquYwqOk+/snQ/U7+eiy3FlisZYNYbgyN/ENE/wTtf3Ye2s3xERI38lQUXEGRcg6C5Mfr5p+lwnEVRLQwbmXX18kU0zj7zUDyIDT4eYBiZ5qx4vj2uBrA3cAPafz+S53EUKlJw71kWIkQQTptpZDqmwEyJtHNTF0tWqgulxtN+cHWF9JcHef2ejJmKbROuaABN181Yn4oNvyX0X2XcXYLDWg9ywR/pEW9lqMclnK0StFRcVWUXuS73KVUoT6giIvzQQL1sOQcymI53+qDKxST0y99kBANpWnrCFG5QbAUXFaJWigyViipNBOiCma0orAhteSiNQMU0diWYUwxAdiK0oTCitQHouTtMqvat1uI0mDx1WN83AILE3QjCqv7w4bQVJMSMrHmfWISGL7WNbZlJzupOUfdTVyugIUKhAEkwBqTYBcg7tdVecrWtafUn52CS4ni61QEOeSBEtBs0x6A+miaY4HtS4uxVVzo8TjBGhGgI9FW0Wi2bQ3/wDYj7Lpu1fDA1lOuwHLAa91on4R62J8gucLxJgDWbbDYJpiOKADrafZN4V4FyQRpp0m86FKVHSB5Iebbn9lFWuDxoa4mNfopCo9xzAx+p90gynIsrEYfwsAMmdpibfr0RR6/EQ6kWkX5x80oXgsgC/X5EITx4TJ0uPXWfY+61ax/Vo/Xoij8OwZq16VObOe0ExNiYNvdfR+EYxlNjGEZWNDR6CNF5D2D4S3N3zrlsRaIcRe+9l6JicbFLK0wXAid4GuisZzbi8qVAdoQXOXG0u0NZjgLPbB+KZt/mGnrKuuH8bp1rfC78J+x3UnKOnLwc+M3NixqOS7ypPcoTK04oFaI3+XTotlTIEaXQRB2i3PdCcUZwsgOQRK0DFwYKwlZUibaIIVTJJOpQipVHbIJKDZK3lQi5YgRyiAQb7jl5KTQoF8x0HuiMQFYjtQWJllI5c2wMIJtRWFCaitQeVftpe95rFxIcZl0iTpDTYCxRGlguBF4BIDmkxra48tFnHcKP2h7mEOa6SIg3zRAJ6yFDCTTApk5S4u+ICAOY5ny0lYzW9WuDgDvRle0W8JAAJ5gaeR5o/7VSgyXZhBFgZ3uJIGgsdoSWEoNHxgOJgtLbjfKHG0Cx57jkVHuHMd3jnBwaZLXavcZNiLE2J9Cp1GvbMQ1wcQO7JBMgGPhME28j581Oi2czTNMgZiBq4k2F5Bm4U3VmlpJD2lx15kmwaNAAcuvOUE1cQW3DXUxrAMkGwzN3H6hWVnlGq7DWacNUBLmtJZBPxW1N9oPLQLhm0ix5Y+QRII0vsuzrYA92KtN5LsxZfxkFo8AuZuLejfJVHavCMcG4qnAa6G1AM3hqAa3A1H1TezFUxgcSByEW1PLzSzxBR6dUQOfmR6681LENLpcdZvAj1VE8I6IjXWOZB0+SsKdSBe4ExH4oIuPUWVEKpB5ddwm6dQkC9gfm4mT0Q00cpgE3/42EfJOcDwPe1Gt21d5CNEhSwvePi5jU7nmV3XZrBZLxG0nceaDo8JgoYGtEAWskOJNrMPhBMSJHsV0OGGUX2HoqnENcek3O1+kJzrt4OG1Q4NtVxu2L7/AM1f4DASYEZjYDdJHDgXcesCT1Vz2bxYDy6IA8Inmf6Lm9nLn/GOop8KeWCLuAv1SL2kWIIO82XQ4fFAxHrBVgyk14uAbRcX910lfO5zvXFSttcrriXAY8VM/wC0/wDE/Yqie0gkEQRqN1pzY9yCXKZKE9BsuQ3ORKjW5QZ8UwR+RS9QRYoMN9EJxWFyg5yDCVgKgStSgTajsS7EdhQMtKOx5ggb69VmCIztJ+Em83HVWeFwLXYk0nWExY29OiBBoXL9oe0VjSoGdnPGnVrT90b+1ajVw9cYdriKT6QcDpmJLgZI1AgCOq4VjfFGwHn4tLj39QpqyLrh8PDg4shsCWwLkGd9oF+pS9Slla/XwiDOrb6kec/LVEokABoY4u3cA3yIF50n3KHiK7ZEC7YLjpmh2Yaek+RU+tfGYKllaavO5kHLaLAj8t1IY6i+oA4OpgNuWkCC4wSQZDiNLdVoYrvapL/C0D4QACT/AAknfnNzog46pNNwFLOySMxAtG9tDsCI+6Wako7sTLu7k1KbZIIs03vLb7W9VKrUjwUDY6mTfeAY080jhH5f3Rk7tPwiRaD+vzWqcRLvBlLHem/IR9IWWnQ1a003GtTguDQxwg5crvDLmEzu4TzCSwmIbVD6DjLa3hygSGVG7tlwyg895CW4Y54ex3eCG3vmby1F/K0pzGV2VKpcG5HeEkNgTBMusbTImRsOhTBz3EOzFanmNMhwaTLcwD2tmAS1xBMzyVXTrEfOR+f5Lo+OYtr6hqU3OBkhzpmTIPiGhEidN+cqbaFDEw2qBh6z3AU3gyxwM3qEC8ncwBB0EKy9do5+nh80bSrLDcIG61jcBUwroqAOH8FQA5XjUZSYg9F0nZerTqgNnx3JB+x32VEOB8JABcbX9YHL9bLuOHYbMBaBG2qqsPh2u8MxfQrouHACxP8ARNdMEx4FOmb6wBfnrfT0XO1apnX9WV1x45iG3t99voucq0SD4YXPlXt/G49HMPcwQF0dPhIFAFouSXeo/ouewEuIERMD3/mvRW4cBobsABPkIV4xj8qyZFPwbEmIN/rbmugo14bO6p6+HDXZm+qkzFAXB8/dajybsX9PHNcMr991yeKquNU03/FPhdz5A9OSlxHFFrHQdvW6rKOLFcAH42b6SFbcXx8JZdMVJQim+JMhwI3HzFj+fqkSVpwaqJclEc9BJQaJUSsJUCg2SorRKyUCdMphhSlNyaw7C4wBJ5IGWFNUarmuDgbgyPRKhsCZ8xuCjUnILD+0MUsdgg5tsRR8TW7kEeNgPIwCOoC8eo0Lk5iNIFjmJtytdencc4gKVKrWa0eFhcGk2zRYeUryjDYzO3K7WJnnMEwpViwpYtzPEHNsNSNCYFr6pGrUBcRmmZILRHnvfd3qUCrBEZZgxafVY4O1Aa1rYI56yCfyUU3RqPGZsCfxCQTE3B5fSEarNNxFMg5tbkNI18XWUmeJMaTnsdYALhfbooDi9Gf4tOQ/JA/RxDWCzPGTe8tPPMBt+SBWYXzmaJBJk7zy3jRIPx9F7iSHnkBy85CYZTfUfmAMECL+ICYIkWsBMFSrAqLWMccxJ8OhdOUnlEj6qWOxDiYb8LxGpbpeC68i/MeaMOEB2Ykm+pJjbQxAOk6I9Xgwawv70EAgBsHNdol3IAEkR0RcPUMABShjA4akCZbz06ymXcDpMp5nnwvGXxXaXWtvDuXkeqRwdOllgTmOU5sxEBkEjLETIdvuOQWq9YvcBs0ktBcTB0Pnr8j1We9XfhjhlfIzuKs1aR/dh1r2EW5R97KPZHEM76q3mDl0BgE6xraFj6UiAQHD8Uhok3OYaae6Wbw6lEmlUY+0PpOztOl4vr0IV2J3HY0K0PgDaeRH6hdBhnjXkLleYYMV2madYVAABB8LgJtLXTMdCUzR7X1KealUBM2uMjuUxsNf5rWLOUrrv20ueSeZPzmAdtkF1eT5LnaHaKiSAZAOrtAPufT+j2E4hSefC8dJkTtobrly19Pw8uN9V2/ZjDB1Vp1gz9129Zi5jsXTEzvlPny9NV1r2rpw9PF+Vy3yKnEtiVzeKrhjrbrpsY7Uf0Xn/afGd28GdfkVa4w9xauchOxb6yqHg/E+7rA2101soVeIF9MybATbkFQ4ev4p6rFvbv4v62PWse8OpgiPin0cD/JVRKlwNzq1BxH8DQ4jcwbx6T7IbiukeXlMqDgo9y4tLgJAME8p0lbe9ao1XCQ0xmEEbHoVWQFpyawOBqVSQwSQh47B1KRh7S36HyKBYlYCtOUECTCmaLyCCDBCTYUxTKB7PJmZlGYUnTKaYUFR2wxAbTY0nwl8uG5aBy3Ekey8yx+HyvhpsLjXzHmNpXddpc/euLvhIAaB+HKemuafXzXEcToEEkTF7GJAkxp0S0kawmJJ3h3nAMfrRHfnMh0tmBtEDTbkqtzjE+QHpr9UZnE3gZYkdbKYui4h7BtI0ndI0qeYmIgXgz4o28P8lF9QkknX6eSymSDO6Kk+SZR6OLqgQCVKtiC4fDEaxp/JCo1BINx6WUXTuG4s8AtdMHWf1qrTDPp1b1JaLfD0N/KRPukKWOpOtUAIGh0t66J2lTpOAyuAOgB011JCIZqvYHOexzgxoloJn4RYSev3QKdcaSRabSHSLmbxcWveYsn8X2Zq5c7MrgbQCSDa8+x1VM/hlWSWse1w1aXZhysDdRVi0mQ0GN7RaNWyOs/WUXDViDmIylsyRmaRa1wPy18iqnG5qIaXPa8vFwyczTuDmER5HdEwfE6c3LR0PgsBpMESdFLCOhFZur2gzu8STMfxiCBM36XU6rqNRoDgQLCHBtZrY3uA4fNVjuJl+UF5dlBAE5oBnQgc50vHzNhxlcC6m4s3IbJGgm46G0b89MxqgcQ4Rhm2dnZN2vpHvKbvNr/EPIEfdQPBKxYH0C2tp8BaxzfOmbk25nTRbLwC6PhOxH1abdUTD0G+FxzU5MBzTAB0uDr5CFrUk/Ruj23x+HAZHcGCC59PxOv/AA59dNgfy6ns7/anlYGYhjqhv42xmJN4IJsuPxXE6zR3D6jK1ObB1wbagO0NuaJWweBqUDUNOph3NIDntf8A4WYgkN7t+pIE5WkHdJYvLfdeq4PtZhsUctJxz5cxa4Zbaa7rzf8AtH4oBWFIGcol3SdB5wuSw2OqYSuX03y6ndrmAlhaW+FxnRpDhbXZKcT4oa9R1Vwbne7MS0ujSIgnSy0mr/huPdGXYiyBncHFv66KHCuH1HZbwOtj7LoanZ55bmYSSOY16XWK6+O9uo7BcUFNhk/Fb6fzVrXY1r3AzlkxGoBu0/RcVw3D1A0NA8QB6XDjI87rpKFcuY0nWIPm0kfSFrjTzePJotRCcVupVJ18kFzlt5jnDMe6jVD23ixHMHZWHaPjra7WhoiDcHUFUBcp0qsEyA4EQQfqDzQQefkoSscbqMoEmFHpuSbCmaRG6BykmGOSdJyYplBHifDzWplrYzASJEzGrfWB7DkvM+IMh7gWlrp+EyDF/QjXRewYN0DqT8gqXtNwWnXBJEP2MXStSPIXu0tG0dRuoOGhV1xrgFWiTbOJ13/mqeqw+vIiETAXEXWNKx46qFxbQzEHmoCvxBy5Rp9kCSnThoCGaaALAjd0InrELMsI7QAS0weouE0kS4fXew2qVGt3yPc03BuIKnisbVOtVxnfNM9SNfdHoMbvZO4XhTHGXOEawprWKNmHdUdaXGFlVr22O2zhK6kPp0btA6KoxrnVnTHqgpmui8EdWn7JtuLef+8fIyP6pl+AtZJVcE4G6J2YfXqjcOnkUwOKWAdmABkB3ibmAImw1gkSqugy5Gh+foiNxZAhzQQdxr7qY1q1dxKm8MDmgZXeJzSXSDacuuYX3g+66HjD2ioym2k5rKTe7p06oDiHPhxId8Jc7wyWmdrCAuHqVmEEARynX3V5W4m1jG1C/vX1P+25pkC0ufVMXmbDN6LP8S3vtYNwAe2KbmUng2afgdFrvAJ23ke65rHYF1OoJEeKHARAIN4I2VwO1jC0t/Zx4tTn++UlI8TrBxBB1ufP9T7LXHU5Z8ekdnWsfTaRExfSZ5roaQbpvzuV592ZxLgG26g6eYkru8HVzCCb6xKuLq3wXdPs5rZFhz+Rnmk+NcOFOHN+F5NuToE/SVoVQ3eDz5fq6sMc4VMO4fxU4cL6ttPyKuJeVzHNQhuR6VJzjDRJ19FM8Oq/gPuPzVYJSokps8Pq/g+Y/NR/6bV/B8x+aBWVhTP/AE2r+D5j81scKrHSmfl+aCkYjMWLEDNNM01ixBZ4bRv65pPE6+g+6xYs8nTi5rjG/kPoVxnGND6LFiROSjxKvu2X/wC3Eebf/hixYqz9b4t8TvJv0Cqn6rFiCL9CoYfVYsQhxiepfb7rFijdCxCdo/AsWIkDGi3ivgCxYoqjxHxen2QKnwt8z/xWLFUBKLU1Hl9ytLFWWt1YO+AeZ+jVtYkHT9mtPRd7wz4vQLFiRv4axenonsLo/wD8b/8A5KxYn1PhXgH7w/6D9Wq+WLFXNhUStrEVpyYoaeqxYiP/2Q=='),
                    ),
                    SizedBox(width: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [Text('KRATOS'),
                                 Text("GOAT oF ALL THE REALMS")],
                    ),
                  ],
                ),
              ),
              ),
              const Card
              (child:
               ListTile(
                leading: Icon(Icons.hdr_strong_outlined),
                title: Text("I DO IT BETTER"),
                ),
               ),
               const Card
              (child:
               ListTile(
                leading: Icon(Icons.folder),
                title: Text("HOME PAGE"),
                ),
               ),
            ],
          ),
        ),
        body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: gods.length,
              itemBuilder: (context, index) {
                final num = gods[index];
                return Dismissible(
                  key: ValueKey(num), // Use ValueKey to uniquely identify each item
                  onDismissed: (direction) {
                    // Show different SnackBars based on swipe direction
                    if (direction == DismissDirection.startToEnd) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("$num DEFEARTED!"),
                          backgroundColor: Colors.red,
                          action: SnackBarAction(
                  label: 'Undo',
                  onPressed: () {
                  },),
                        ),
                      );
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("$num WONN!!"),
                          backgroundColor: Colors.green,
                          action: SnackBarAction(
                  label: 'Undo',
                  onPressed: () {
                  },
                          )
                        ),
                      );
                    }

                    // Remove the item from the list and update the state
                    setState(() {
                      gods.removeAt(index);
                      
                    });
                  },
                  background: Container(color: Colors.red),
                  secondaryBackground: Container(color: Colors.green),
                  child: Card(
                    child: ListTile(
                      title: Text(num),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      )
    );

  }
}