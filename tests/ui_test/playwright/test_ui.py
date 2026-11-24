"""
Playwright test suite (Python) corresponding to tests/ui_test/ui_test.robot.
Covers UI smoke and interaction tests for the multilingual automation sample.
"""
import os
import pytest
from playwright.sync_api import Page, expect

BASE_URL = os.getenv("BASE_URL", "https://qatestjob.yojeanchang.workers.dev")
UI_URL = os.getenv("UI_URL", f"{BASE_URL}?lang=en")

CONTACT_ELEMENTS = [
    "#name",
    "#email",
    "#topic",
    "#message",
    "#subscribe",
    '[data-testid="contact-submit"]',
    "#form-status",
]

LOGIN_ELEMENTS = [
    "#username",
    "#password",
    "#show-password",
    '[data-testid="login-submit"]',
    "#forgot-button",
    "#login-status",
    "#details-toggle",
]


@pytest.fixture(autouse=True)
def open_sample_page(page: Page):
    """Corresponds to Robot Framework 'Open Sample Page' keyword."""
    page.goto(UI_URL)
    yield


def test_page_opens_with_expected_title(page: Page):
    """Page Opens With Expected Title"""
    expect(page).to_have_title("Automation Practice Page")


def test_button_section_has_three_visible_buttons_and_behaves_correctly(page: Page):
    """Button Section Has Three Visible Buttons And Behaves Correctly"""
    primary_btn = page.locator('[data-testid="action-primary"]')
    secondary_btn = page.locator('[data-testid="action-secondary"]')
    reset_btn = page.locator('[data-testid="action-reset"]')

    expect(primary_btn).to_be_visible()
    expect(secondary_btn).to_be_visible()
    expect(reset_btn).to_be_visible()

    expect(page.locator("#buttons button")).to_have_count(3)

    heading = page.locator("#buttons h2")
    initial_heading_color = heading.evaluate("el => window.getComputedStyle(el).color")

    primary_btn.click()
    expect(page.locator("#button-status")).to_have_text("Button clicked successfully.")

    secondary_btn.click()
    expect(page.locator("#button-status")).to_have_text("The page accent changed.")
    changed_heading_color = heading.evaluate("el => window.getComputedStyle(el).color")
    assert changed_heading_color != initial_heading_color

    page.locator('#section-navigation [data-section="forms"]').click()
    page.locator("#name").fill("Sample User")
    page.locator("#email").fill("sample@example.com")

    page.locator('#section-navigation [data-section="login"]').click()
    page.locator("#username").fill("sample-user")
    page.locator("#password").fill("demo-password")
    page.locator("#details-toggle").check()
    expect(page.locator("#details-panel")).to_be_visible()

    page.locator('#section-navigation [data-section="buttons"]').click()
    reset_btn.click()
    expect(page.locator("#button-status")).to_have_text("The page has been reset.")
    reset_heading_color = heading.evaluate("el => window.getComputedStyle(el).color")
    assert reset_heading_color == initial_heading_color

    expect(page.locator("#name")).to_have_value("")
    expect(page.locator("#email")).to_have_value("")
    expect(page.locator("#username")).to_have_value("")
    expect(page.locator("#password")).to_have_value("")
    expect(page.locator("#details-panel")).to_be_hidden()


def test_navigation_switches_between_sections(page: Page):
    """Navigation Switches Between Sections"""
    page.locator('#section-navigation [data-section="forms"]').click()
    expect(page.locator("#forms")).to_be_visible()
    expect(page.locator("#buttons")).to_be_hidden()
    expect(page.locator('#section-navigation [aria-current="page"]')).to_have_text("Forms")

    page.locator('#section-navigation [data-section="login"]').click()
    expect(page.locator("#login")).to_be_visible()
    expect(page.locator("#forms")).to_be_hidden()


def test_language_popup_offers_english_japanese_and_traditional_chinese(page: Page):
    """Language Popup Offers English Japanese And Traditional Chinese"""
    page.locator("#language-switcher summary").click()
    expect(page.locator('.language-menu [data-lang="en"]')).to_be_visible()
    expect(page.locator('.language-menu [data-lang="ja"]')).to_be_visible()
    expect(page.locator('.language-menu [data-lang="zh"]')).to_be_visible()
    zh_option = page.locator('.language-menu [data-lang="zh"]')
    expect(zh_option).to_contain_text("繁體中文")


def test_contact_form_shows_all_controls(page: Page):
    """Contact Form Shows All Controls"""
    page.locator('#section-navigation [data-section="forms"]').click()
    expect(page.locator("#forms")).to_be_visible()

    for selector in CONTACT_ELEMENTS:
        expect(page.locator(selector)).to_be_visible()

    expect(page.locator('label[for="name"]')).to_have_text("Name")
    expect(page.locator('label[for="email"]')).to_have_text("Email address")
    expect(page.locator('label[for="topic"]')).to_have_text("Topic")
    expect(page.locator('label[for="message"]')).to_have_text("Message")


def test_login_panel_shows_all_controls_and_expandable_fields(page: Page):
    """Login Panel Shows All Controls And Expandable Fields"""
    page.locator('#section-navigation [data-section="login"]').click()
    expect(page.locator("#login")).to_be_visible()

    for selector in LOGIN_ELEMENTS:
        expect(page.locator(selector)).to_be_visible()

    expect(page.locator('label[for="username"]')).to_have_text("Username")
    expect(page.locator('label[for="password"]')).to_have_text("Password")
    expect(page.locator("#details-panel")).to_be_hidden()

    page.locator("#details-toggle").check()
    expect(page.locator("#details-panel")).to_be_visible()
    expect(page.locator("#favorite-color")).to_be_visible()
    expect(page.locator('input[name="experience"][value="beginner"]')).to_be_visible()
    expect(page.locator('input[name="experience"][value="experienced"]')).to_be_visible()


def test_drag_and_drop_updates_drop_area_status(page: Page):
    """Drag And Drop Updates Drop Area Status"""
    page.locator('#section-navigation [data-section="drag-drop"]').click()
    expect(page.locator("#drag-drop")).to_be_visible()
    expect(page.locator("#drop-status")).to_have_text("No item selected")

    page.locator('[data-testid="drag-item-alpha"]').drag_to(
        page.locator('[data-testid="drop-zone"]')
    )
    expect(page.locator("#dropped-item")).to_have_text("First item")
    expect(page.locator("#drop-status")).to_have_text("Dropped item - First item")
