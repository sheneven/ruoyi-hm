import mediaQuery from '@ohos.mediaquery';

/**
 * Media query listener.
 */
class MediaQueryModel {
  private listener = mediaQuery.matchMediaSync(`(height <= 360vp)`);

  /**
   * Method for media query to trigger execution.
   *
   * @param mediaQueryResult Media query result.
   */
  private onPortrait(mediaQueryResult: mediaQuery.MediaQueryResult): void {
    AppStorage.set<boolean>('isMinHeight', mediaQueryResult.matches);
  }

  /**
   * Register listener.
   */
  public register(): void {
    this.listener.on('change', this.onPortrait);
  }

  /**
   * Deregister Listener.
   */
  public unRegister(): void {
    this.listener.off('change', this.onPortrait);
  }
}

let mediaQueryModel = new MediaQueryModel();

export default mediaQueryModel as MediaQueryModel;