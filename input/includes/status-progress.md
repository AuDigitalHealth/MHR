{% assign current = include.status %}

<div style="display: flex; align-items: center; margin: 20px 0;">
  
  <!-- WIP Badge -->
  {% if current == "firstpass" or current == "verified" or current == "final" %}
    <span title="Work in Progress - Initial draft, content may be incomplete or subject to change" style="display: inline-block; padding: 8px 12px; border-radius: 20px; font-size: 12px; font-weight: bold; background-color: #1b5a29; color: white;">✓ WIP</span>
  {% elsif current == "wip" %}
    <span title="Work in Progress - Initial draft, content may be incomplete or subject to change" style="display: inline-block; padding: 8px 12px; border-radius: 20px; font-size: 12px; font-weight: bold; background-color: #ffc107; color: #212529;">🚧 WIP</span>
  {% else %}
    <span title="Work in Progress - Initial draft, content may be incomplete or subject to change" style="display: inline-block; padding: 8px 12px; border-radius: 20px; font-size: 12px; font-weight: bold; background-color: #e9ecef; color: #6c757d;">WIP</span>
  {% endif %}
  
  {% if current == "firstpass" or current == "verified" or current == "final" %}
    <span style="margin: 0 8px; color: #2e643b;">→</span>
  {% else %}
    <span style="margin: 0 8px; color: #ccc;">→</span>
  {% endif %}
  
  <!-- First Pass Badge -->
  {% if current == "verified" or current == "final" %}
    <span title="First complete version ready for initial peer review" style="display: inline-block; padding: 8px 12px; border-radius: 20px; font-size: 12px; font-weight: bold; background-color: #1b5a29; color: white;">✓ First pass</span>
  {% elsif current == "firstpass" %}
    <span title="First complete version ready for initial peer review" style="display: inline-block; padding: 8px 12px; border-radius: 20px; font-size: 12px; font-weight: bold; background-color: #28a745; color: white;">✓ First pass</span>
  {% else %}
    <span title="First complete version ready for initial peer review" style="display: inline-block; padding: 8px 12px; border-radius: 20px; font-size: 12px; font-weight: bold; background-color: #e9ecef; color: #6c757d;">First pass</span>
  {% endif %}
  
  {% if current == "verified" or current == "final" %}
    <span style="margin: 0 8px; color: #2e643b;">→</span>
  {% else %}
    <span style="margin: 0 8px; color: #ccc;">→</span>
  {% endif %}
  
  <!-- Verified Badge -->
  {% if current == "final" %}
    <span title="Content has been peer reviewed and verified for accuracy" style="display: inline-block; padding: 8px 12px; border-radius: 20px; font-size: 12px; font-weight: bold; background-color: #1b5a29; color: white;">✓ Verified</span>
  {% elsif current == "verified" %}
    <span title="Content has been peer reviewed and verified for accuracy" style="display: inline-block; padding: 8px 12px; border-radius: 20px; font-size: 12px; font-weight: bold; background-color: #28a745; color: white;">✓ Verified</span>
  {% else %}
    <span title="Content has been peer reviewed and verified for accuracy" style="display: inline-block; padding: 8px 12px; border-radius: 20px; font-size: 12px; font-weight: bold; background-color: #e9ecef; color: #6c757d;">Verified</span>
  {% endif %}
  
  {% if current == "final" %}
    <span style="margin: 0 8px; color: #2e643b;">→</span>
  {% else %}
    <span style="margin: 0 8px; color: #ccc;">→</span>
  {% endif %}
  
  <!-- Final Badge -->
  {% if current == "final" %}
    <span title="Content is complete and approved for publication" style="display: inline-block; padding: 8px 12px; border-radius: 20px; font-size: 12px; font-weight: bold; background-color: #28a745; color: white;">✅ Final</span>
  {% else %}
    <span title="Content is complete and approved for publication" style="display: inline-block; padding: 8px 12px; border-radius: 20px; font-size: 12px; font-weight: bold; background-color: #e9ecef; color: #6c757d;">Final</span>
  {% endif %}

</div>