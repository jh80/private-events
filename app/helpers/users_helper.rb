module UsersHelper
  def to_whom(user, choices = false)
    is_you = user == current_user
    person = is_you ? 'you' : "#{@user.email}"
    if choices
      following = is_you ? choices[0] : choices [1]
      return person + following
    end
    person
  end
end
