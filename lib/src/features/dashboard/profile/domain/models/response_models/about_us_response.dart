class AboutUsResponse {
  AboutUS? aboutUS;
  List<Service>? service;
  List<Contact>? contact;
  List<Faq>? faq;
  List<Blog>? blog;
  List<AssociatePartner>? associatePartner;
  List<Testimonials>? testimonials;
  TermsConditionData? termsConditionData;
  PrivacyPolicyData? privacyPolicyData;
  SocialLinksData? socialLinksData;
  List<HomepageSlider>? homepageSlider;
  WayWorkData? wayWorkData;

  AboutUsResponse({
    this.aboutUS,
    this.service,
    this.contact,
    this.faq,
    this.blog,
    this.associatePartner,
    this.testimonials,
    this.termsConditionData,
    this.privacyPolicyData,
    this.socialLinksData,
    this.homepageSlider,
    this.wayWorkData,
  });

  AboutUsResponse.fromJson(Map<String, dynamic> json) {
    aboutUS = (json['aboutUS'] as Map<String,dynamic>?) != null ? AboutUS.fromJson(json['aboutUS'] as Map<String,dynamic>) : null;
    service = (json['service'] as List?)?.map((dynamic e) => Service.fromJson(e as Map<String,dynamic>)).toList();
    contact = (json['contact'] as List?)?.map((dynamic e) => Contact.fromJson(e as Map<String,dynamic>)).toList();
    faq = (json['faq'] as List?)?.map((dynamic e) => Faq.fromJson(e as Map<String,dynamic>)).toList();
    blog = (json['blog'] as List?)?.map((dynamic e) => Blog.fromJson(e as Map<String,dynamic>)).toList();
    associatePartner = (json['associatePartner'] as List?)?.map((dynamic e) => AssociatePartner.fromJson(e as Map<String,dynamic>)).toList();
    testimonials = (json['testimonials'] as List?)?.map((dynamic e) => Testimonials.fromJson(e as Map<String,dynamic>)).toList();
    termsConditionData = (json['termsConditionData'] as Map<String,dynamic>?) != null ? TermsConditionData.fromJson(json['termsConditionData'] as Map<String,dynamic>) : null;
    privacyPolicyData = (json['privacyPolicyData'] as Map<String,dynamic>?) != null ? PrivacyPolicyData.fromJson(json['privacyPolicyData'] as Map<String,dynamic>) : null;
    socialLinksData = (json['socialLinksData'] as Map<String,dynamic>?) != null ? SocialLinksData.fromJson(json['socialLinksData'] as Map<String,dynamic>) : null;
    homepageSlider = (json['homepageSlider'] as List?)?.map((dynamic e) => HomepageSlider.fromJson(e as Map<String,dynamic>)).toList();
    wayWorkData = (json['wayWorkData'] as Map<String,dynamic>?) != null ? WayWorkData.fromJson(json['wayWorkData'] as Map<String,dynamic>) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = <String, dynamic>{};
    json['aboutUS'] = aboutUS?.toJson();
    json['service'] = service?.map((e) => e.toJson()).toList();
    json['contact'] = contact?.map((e) => e.toJson()).toList();
    json['faq'] = faq?.map((e) => e.toJson()).toList();
    json['blog'] = blog?.map((e) => e.toJson()).toList();
    json['associatePartner'] = associatePartner?.map((e) => e.toJson()).toList();
    json['testimonials'] = testimonials?.map((e) => e.toJson()).toList();
    json['termsConditionData'] = termsConditionData?.toJson();
    json['privacyPolicyData'] = privacyPolicyData?.toJson();
    json['socialLinksData'] = socialLinksData?.toJson();
    json['homepageSlider'] = homepageSlider?.map((e) => e.toJson()).toList();
    json['wayWorkData'] = wayWorkData?.toJson();
    return json;
  }
}

class AboutUS {
  int? id;
  String? title;
  String? description;
  String? image;
  String? pageName;
  String? createdAt;
  String? updatedAt;
  int? status;
  String? aboutUsImageUrl;

  AboutUS({
    this.id,
    this.title,
    this.description,
    this.image,
    this.pageName,
    this.createdAt,
    this.updatedAt,
    this.status,
    this.aboutUsImageUrl,
  });

  AboutUS.fromJson(Map<String, dynamic> json) {
    id = json['id'] as int?;
    title = json['title'] as String?;
    description = json['description'] as String?;
    image = json['image'] as String?;
    pageName = json['pageName'] as String?;
    createdAt = json['created_at'] as String?;
    updatedAt = json['updated_at'] as String?;
    status = json['status'] as int?;
    aboutUsImageUrl = json['about_us_image_url'] as String?;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = <String, dynamic>{};
    json['id'] = id;
    json['title'] = title;
    json['description'] = description;
    json['image'] = image;
    json['pageName'] = pageName;
    json['created_at'] = createdAt;
    json['updated_at'] = updatedAt;
    json['status'] = status;
    json['about_us_image_url'] = aboutUsImageUrl;
    return json;
  }
}

class Service {
  int? id;
  String? serviceName;
  String? description;
  String? imageName;
  int? isactive;
  int? isdeleted;
  String? createdAt;
  String? updatedAt;
  String? serviceImageUrl;

  Service({
    this.id,
    this.serviceName,
    this.description,
    this.imageName,
    this.isactive,
    this.isdeleted,
    this.createdAt,
    this.updatedAt,
    this.serviceImageUrl,
  });

  Service.fromJson(Map<String, dynamic> json) {
    id = json['id'] as int?;
    serviceName = json['service_name'] as String?;
    description = json['description'] as String?;
    imageName = json['image_name'] as String?;
    isactive = json['isactive'] as int?;
    isdeleted = json['isdeleted'] as int?;
    createdAt = json['created_at'] as String?;
    updatedAt = json['updated_at'] as String?;
    serviceImageUrl = json['service_image_url'] as String?;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = <String, dynamic>{};
    json['id'] = id;
    json['service_name'] = serviceName;
    json['description'] = description;
    json['image_name'] = imageName;
    json['isactive'] = isactive;
    json['isdeleted'] = isdeleted;
    json['created_at'] = createdAt;
    json['updated_at'] = updatedAt;
    json['service_image_url'] = serviceImageUrl;
    return json;
  }
}

class Contact {
  int? id;
  String? email;
  String? contactno;
  String? address;
  int? isactive;
  int? isdeleted;
  String? createdAt;
  String? updatedAt;

  Contact({
    this.id,
    this.email,
    this.contactno,
    this.address,
    this.isactive,
    this.isdeleted,
    this.createdAt,
    this.updatedAt,
  });

  Contact.fromJson(Map<String, dynamic> json) {
    id = json['id'] as int?;
    email = json['email'] as String?;
    contactno = json['contactno'] as String?;
    address = json['address'] as String?;
    isactive = json['isactive'] as int?;
    isdeleted = json['isdeleted'] as int?;
    createdAt = json['created_at'] as String?;
    updatedAt = json['updated_at'] as String?;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = <String, dynamic>{};
    json['id'] = id;
    json['email'] = email;
    json['contactno'] = contactno;
    json['address'] = address;
    json['isactive'] = isactive;
    json['isdeleted'] = isdeleted;
    json['created_at'] = createdAt;
    json['updated_at'] = updatedAt;
    return json;
  }
}

class Faq {
  int? id;
  String? question;
  String? answer;
  int? isdeleted;
  String? createdAt;
  String? updatedAt;

  Faq({
    this.id,
    this.question,
    this.answer,
    this.isdeleted,
    this.createdAt,
    this.updatedAt,
  });

  Faq.fromJson(Map<String, dynamic> json) {
    id = json['id'] as int?;
    question = json['question'] as String?;
    answer = json['answer'] as String?;
    isdeleted = json['isdeleted'] as int?;
    createdAt = json['created_at'] as String?;
    updatedAt = json['updated_at'] as String?;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = <String, dynamic>{};
    json['id'] = id;
    json['question'] = question;
    json['answer'] = answer;
    json['isdeleted'] = isdeleted;
    json['created_at'] = createdAt;
    json['updated_at'] = updatedAt;
    return json;
  }
}

class Blog {
  int? id;
  String? title;
  String? description;
  String? authorName;
  String? imageName;
  int? isactive;
  int? isdeleted;
  String? createdAt;
  String? updatedAt;
  String? blogImageUrl;

  Blog({
    this.id,
    this.title,
    this.description,
    this.authorName,
    this.imageName,
    this.isactive,
    this.isdeleted,
    this.createdAt,
    this.updatedAt,
    this.blogImageUrl,
  });

  Blog.fromJson(Map<String, dynamic> json) {
    id = json['id'] as int?;
    title = json['title'] as String?;
    description = json['description'] as String?;
    authorName = json['author_name'] as String?;
    imageName = json['image_name'] as String?;
    isactive = json['isactive'] as int?;
    isdeleted = json['isdeleted'] as int?;
    createdAt = json['created_at'] as String?;
    updatedAt = json['updated_at'] as String?;
    blogImageUrl = json['blog_image_url'] as String?;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = <String, dynamic>{};
    json['id'] = id;
    json['title'] = title;
    json['description'] = description;
    json['author_name'] = authorName;
    json['image_name'] = imageName;
    json['isactive'] = isactive;
    json['isdeleted'] = isdeleted;
    json['created_at'] = createdAt;
    json['updated_at'] = updatedAt;
    json['blog_image_url'] = blogImageUrl;
    return json;
  }
}

class AssociatePartner {
  int? id;
  String? image;
  int? isdeleted;
  String? createdAt;
  String? updatedAt;

  AssociatePartner({
    this.id,
    this.image,
    this.isdeleted,
    this.createdAt,
    this.updatedAt,
  });

  AssociatePartner.fromJson(Map<String, dynamic> json) {
    id = json['id'] as int?;
    image = json['image'] as String?;
    isdeleted = json['isdeleted'] as int?;
    createdAt = json['created_at'] as String?;
    updatedAt = json['updated_at'] as String?;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = <String, dynamic>{};
    json['id'] = id;
    json['image'] = image;
    json['isdeleted'] = isdeleted;
    json['created_at'] = createdAt;
    json['updated_at'] = updatedAt;
    return json;
  }
}

class Testimonials {
  int? id;
  String? name;
  String? description;
  int? isdeleted;
  String? createdAt;
  String? updatedAt;

  Testimonials({
    this.id,
    this.name,
    this.description,
    this.isdeleted,
    this.createdAt,
    this.updatedAt,
  });

  Testimonials.fromJson(Map<String, dynamic> json) {
    id = json['id'] as int?;
    name = json['name'] as String?;
    description = json['description'] as String?;
    isdeleted = json['isdeleted'] as int?;
    createdAt = json['created_at'] as String?;
    updatedAt = json['updated_at'] as String?;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = <String, dynamic>{};
    json['id'] = id;
    json['name'] = name;
    json['description'] = description;
    json['isdeleted'] = isdeleted;
    json['created_at'] = createdAt;
    json['updated_at'] = updatedAt;
    return json;
  }
}

class TermsConditionData {
  int? id;
  String? title;
  String? description;
  String? image;
  String? pageName;
  String? createdAt;
  String? updatedAt;
  int? status;

  TermsConditionData({
    this.id,
    this.title,
    this.description,
    this.image,
    this.pageName,
    this.createdAt,
    this.updatedAt,
    this.status,
  });

  TermsConditionData.fromJson(Map<String, dynamic> json) {
    id = json['id'] as int?;
    title = json['title'] as String?;
    description = json['description'] as String?;
    image = json['image'] as String?;
    pageName = json['pageName'] as String?;
    createdAt = json['created_at'] as String?;
    updatedAt = json['updated_at'] as String?;
    status = json['status'] as int?;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = <String, dynamic>{};
    json['id'] = id;
    json['title'] = title;
    json['description'] = description;
    json['image'] = image;
    json['pageName'] = pageName;
    json['created_at'] = createdAt;
    json['updated_at'] = updatedAt;
    json['status'] = status;
    return json;
  }
}

class PrivacyPolicyData {
  int? id;
  String? title;
  String? description;
  String? image;
  String? pageName;
  String? createdAt;
  String? updatedAt;
  int? status;

  PrivacyPolicyData({
    this.id,
    this.title,
    this.description,
    this.image,
    this.pageName,
    this.createdAt,
    this.updatedAt,
    this.status,
  });

  PrivacyPolicyData.fromJson(Map<String, dynamic> json) {
    id = json['id'] as int?;
    title = json['title'] as String?;
    description = json['description'] as String?;
    image = json['image'] as String?;
    pageName = json['pageName'] as String?;
    createdAt = json['created_at'] as String?;
    updatedAt = json['updated_at'] as String?;
    status = json['status'] as int?;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = <String, dynamic>{};
    json['id'] = id;
    json['title'] = title;
    json['description'] = description;
    json['image'] = image;
    json['pageName'] = pageName;
    json['created_at'] = createdAt;
    json['updated_at'] = updatedAt;
    json['status'] = status;
    return json;
  }
}

class SocialLinksData {
  int? id;
  String? websiteTitle;
  String? websiteLogo;
  String? instagram;
  String? linkedIn;
  String? twitter;
  String? facebook;
  String? youTube;
  String? createdAt;
  String? updatedAt;

  SocialLinksData({
    this.id,
    this.websiteTitle,
    this.websiteLogo,
    this.instagram,
    this.linkedIn,
    this.twitter,
    this.facebook,
    this.youTube,
    this.createdAt,
    this.updatedAt,
  });

  SocialLinksData.fromJson(Map<String, dynamic> json) {
    id = json['id'] as int?;
    websiteTitle = json['website_title'] as String?;
    websiteLogo = json['website_logo'] as String?;
    instagram = json['instagram'] as String?;
    linkedIn = json['linkedIn'] as String?;
    twitter = json['twitter'] as String?;
    facebook = json['facebook'] as String?;
    youTube = json['youTube'] as String?;
    createdAt = json['created_at'] as String?;
    updatedAt = json['updated_at'] as String?;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = <String, dynamic>{};
    json['id'] = id;
    json['website_title'] = websiteTitle;
    json['website_logo'] = websiteLogo;
    json['instagram'] = instagram;
    json['linkedIn'] = linkedIn;
    json['twitter'] = twitter;
    json['facebook'] = facebook;
    json['youTube'] = youTube;
    json['created_at'] = createdAt;
    json['updated_at'] = updatedAt;
    return json;
  }
}

class HomepageSlider {
  int? id;
  String? image;
  int? isdeleted;
  String? createdAt;
  String? updatedAt;
  String? sliderImageUrl;

  HomepageSlider({
    this.id,
    this.image,
    this.isdeleted,
    this.createdAt,
    this.updatedAt,
    this.sliderImageUrl,
  });

  HomepageSlider.fromJson(Map<String, dynamic> json) {
    id = json['id'] as int?;
    image = json['image'] as String?;
    isdeleted = json['isdeleted'] as int?;
    createdAt = json['created_at'] as String?;
    updatedAt = json['updated_at'] as String?;
    sliderImageUrl = json['slider_image_url'] as String?;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = <String, dynamic>{};
    json['id'] = id;
    json['image'] = image;
    json['isdeleted'] = isdeleted;
    json['created_at'] = createdAt;
    json['updated_at'] = updatedAt;
    json['slider_image_url'] = sliderImageUrl;
    return json;
  }
}

class WayWorkData {
  int? id;
  String? title;
  String? description;
  String? image;
  String? pageName;
  String? createdAt;
  String? updatedAt;
  int? status;

  WayWorkData({
    this.id,
    this.title,
    this.description,
    this.image,
    this.pageName,
    this.createdAt,
    this.updatedAt,
    this.status,
  });

  WayWorkData.fromJson(Map<String, dynamic> json) {
    id = json['id'] as int?;
    title = json['title'] as String?;
    description = json['description'] as String?;
    image = json['image'] as String?;
    pageName = json['pageName'] as String?;
    createdAt = json['created_at'] as String?;
    updatedAt = json['updated_at'] as String?;
    status = json['status'] as int?;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = <String, dynamic>{};
    json['id'] = id;
    json['title'] = title;
    json['description'] = description;
    json['image'] = image;
    json['pageName'] = pageName;
    json['created_at'] = createdAt;
    json['updated_at'] = updatedAt;
    json['status'] = status;
    return json;
  }
}