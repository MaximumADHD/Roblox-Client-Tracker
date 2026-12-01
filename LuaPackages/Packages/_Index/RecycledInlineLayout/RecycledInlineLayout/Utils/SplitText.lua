--!strict
-- Ported from inline-layout's SplitText, keeping only the Word and Symbol strategies.
export type SplitBy = "Word" | "Symbol"

local SplitByEnum = table.freeze({
	Word = "Word" :: "Word",
	Symbol = "Symbol" :: "Symbol",
})

local UP = 1
local DOWN = -1

local whitespacePattern = "%s"

local function isWhitespace(symbol: string): boolean
	return symbol:match(whitespacePattern) ~= nil
end

local function codepointEnd(str: string, codepointIndex: number): number
	local nextOffset = utf8.offset(str, codepointIndex + 1)
	return if nextOffset ~= nil then nextOffset - 1 else #str
end

type StrategyState = {
	_text: string,
	_initialGuess: number,
	_index: number,
	_codepointIndex: number,
	_step: number,
	direction: number,
}

type Strategy = {
	new: (text: string, codepointsNumber: number, currentWidth: number, desiredWidth: number) -> StrategyState,
	findPossibleBreak: (state: StrategyState) -> number,
	setDirection: (state: StrategyState, direction: number) -> (),
}

local function newState(text: string): StrategyState
	return { _text = text, _initialGuess = 1, _index = 1, _codepointIndex = 1, _step = 0, direction = UP }
end

local SplitByWord = {}

function SplitByWord.new(text: string, codepointsNumber: number, currentWidth: number, desiredWidth: number)
	local instance = newState(text)
	instance._initialGuess = SplitByWord._guessInitialBreak(instance, codepointsNumber, currentWidth, desiredWidth)
	instance._index = instance._initialGuess
	SplitByWord.setDirection(instance, UP)
	return instance
end

function SplitByWord._guessInitialBreak(
	self: StrategyState,
	_codepointsNumber: number,
	currentWidth: number,
	desiredWidth: number
): number
	return math.max(math.floor(#self._text * desiredWidth / currentWidth), 1)
end

function SplitByWord.findPossibleBreak(self: StrategyState): number
	local index = self._index
	while (self.direction == UP and index <= #self._text) or (self.direction == DOWN and index > 0) do
		local char = self._text:sub(index, index)
		if isWhitespace(char) then
			self._index = index + self._step
			return index - 1
		end
		index += self._step
	end
	return index
end

function SplitByWord.setDirection(self: StrategyState, direction: number)
	self.direction = direction
	if direction ~= UP then
		self._index = self._initialGuess
	end
	self._step = if direction == UP then 1 else -1
end

local SplitBySymbol = {}

function SplitBySymbol.new(text: string, codepointsNumber: number, currentWidth: number, desiredWidth: number)
	local instance = newState(text)
	instance._initialGuess = SplitBySymbol._guessInitialBreak(instance, codepointsNumber, currentWidth, desiredWidth)
	instance._codepointIndex = instance._initialGuess
	return instance
end

function SplitBySymbol._guessInitialBreak(
	_self: StrategyState,
	codepointsNumber: number,
	currentWidth: number,
	desiredWidth: number
): number
	return math.max(math.floor(codepointsNumber * desiredWidth / currentWidth), 1)
end

function SplitBySymbol.findPossibleBreak(self: StrategyState): number
	self._codepointIndex += self._step
	return codepointEnd(self._text, self._codepointIndex)
end

function SplitBySymbol.setDirection(self: StrategyState, direction: number)
	self.direction = direction
	self._step = if direction == UP then 1 else -1
end

local function splitWith(
	strategy: Strategy,
	getWidth: (text: string) -> number,
	text: string,
	length: number,
	currentWidth: number,
	desiredWidth: number
): (string?, number?)
	local instance = strategy.new(text, length, currentWidth, desiredWidth)
	local headText, headEndOffset
	local direction, nextDirection = nil, nil
	local lastHeadEndOffset

	headEndOffset = strategy.findPossibleBreak(instance)
	headText = text:sub(1, headEndOffset)
	local headTextWidth = getWidth(headText)
	direction = if headTextWidth > desiredWidth then DOWN else UP
	lastHeadEndOffset = headEndOffset

	strategy.setDirection(instance, direction)

	local breakWhile = 0
	while breakWhile < length do
		headEndOffset = strategy.findPossibleBreak(instance)
		headText = text:sub(1, headEndOffset)
		headTextWidth = getWidth(headText)
		nextDirection = if headTextWidth > desiredWidth then DOWN else UP

		if direction ~= nextDirection then
			if direction == UP then
				headEndOffset = lastHeadEndOffset
				headText = text:sub(1, headEndOffset)
			end
			break
		end
		direction = nextDirection
		lastHeadEndOffset = headEndOffset
		breakWhile += 1
	end
	return headText, headEndOffset
end

local function split(
	splitBy: SplitBy,
	getWidth: (text: string) -> number,
	text: string,
	desiredWidth: number
): (string, string?)
	local codepointsNumber = utf8.len(text)
	if codepointsNumber == nil then
		warn("Failed to get string length, it is probably malformed or non utf8")
		return text
	end

	local currentWidth = getWidth(text)
	if currentWidth <= desiredWidth then
		return text
	end

	local strategy = if splitBy == SplitByEnum.Word then SplitByWord else SplitBySymbol
	local headText, headEndOffset = splitWith(strategy, getWidth, text, codepointsNumber, currentWidth, desiredWidth)

	if headEndOffset == 0 or headEndOffset == #text then
		return text
	end

	local tailText = text:sub((headEndOffset :: number) + 1)
	return headText :: string, tailText
end

return {
	split = split,
	SplitBy = SplitByEnum,
}
