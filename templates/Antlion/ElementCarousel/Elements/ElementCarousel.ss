<% require css('antlion/element-carousel:client/css/carouselcard.css') %>
<% cached $SlidesCacheKey %>
<div class="element-carousel {$ThemeClass}"<% if $CarouselStyle %> style="{$CarouselStyle}"<% end_if %>>
<% if $Title && $ShowTitle %>
    <% with $HeadingTag %>
        <%-- <div class="cell"> --%>
          <{$Me} class="element-title">$Up.Title.XML</{$Me}>
        <%-- </div> --%>
    <% end_with %>
<% end_if %>
<%-- <div class="cell element-carousel"> --%>
  <div class="swiper <% if $ExtraClass %> $ExtraClass<% end_if %>" id="carousel-{$ID}" data-element-carousel>
    <div class="swiper-wrapper">
      <% loop $Slides %>
        <% if $Up.SlideAppearance == 'Cover' %>
          <% include ElementCarouselCoverSlide CardAlignClass=$Up.CardHorizontalAlignClass, CardHAlign=$Up.CardHorizontalAlign, CoverVAlignClass=$Up.CoverVerticalAlignClass, CoverPaddingClass=$Up.CoverPaddingClass, CardRatio=$Up.CoverAspectRatioCss %>
        <% else %>
          <% include ElementCarouselSlide CardAlignClass=$Up.CardHorizontalAlignClass, CardHAlign=$Up.CardHorizontalAlign, CardRatio=$Up.CoverAspectRatioCss %>
        <% end_if %>

      <% end_loop %>
    </div>

    <% if $Pagination && $PaginationType == 'fraction' %>
      <div class="carousel-controls">
        <% if $Navigation %>
          <button type="button" class="swiper-button-prev carousel-controls__button" aria-label="Previous slide">
            <svg aria-hidden="true" focusable="false" viewBox="0 0 24 24" width="20" height="20"><path d="M19 12H5M12 19l-7-7 7-7" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/></svg>
          </button>
        <% end_if %>
        <div class="swiper-pagination carousel-controls__fraction" aria-label="Carousel pagination"></div>
        <% if $Navigation %>
          <button type="button" class="swiper-button-next carousel-controls__button" aria-label="Next slide">
            <svg aria-hidden="true" focusable="false" viewBox="0 0 24 24" width="20" height="20"><path d="M5 12h14M12 5l7 7-7 7" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/></svg>
          </button>
        <% end_if %>
      </div>
    <% else %>
    <% if $Pagination %><div class="swiper-pagination" aria-label="Carousel pagination"></div><% end_if %>
    <% if $Navigation %>
      <button class="swiper-button-prev" aria-label="Previous slide"></button>
      <button class="swiper-button-next" aria-label="Next slide"></button>
    <% end_if %>
    <% end_if %>
    <% if $Scrollbar %><div class="swiper-scrollbar"></div><% end_if %>
  </div>
<%-- </div> --%>
<%-- <% require javascript('https://cdn.jsdelivr.net/npm/swiper@11/swiper-bundle.min.js') %> --%>
<%-- <% require javascript('elements/element-carousel:client/js/swiper-bundle.min.js') %> --%>

</div>

<script>
document.addEventListener('DOMContentLoaded', function(){
  var el = document.getElementById('carousel-{$ID}');
  if (!el) return;
  var options = {$CarouselOptionsJSON.RAW};
  if (options.pagination && options.pagination.type === 'fraction') {
    options.pagination.renderFraction = function (currentClass, totalClass) {
      return '<span class="' + currentClass + '"></span> <%t Carousel.FRACTION_OF 'of' %> <span class="' + totalClass + '"></span>';
    };
  }
  new Swiper(el, options);
});
</script>
<% end_cached %>
