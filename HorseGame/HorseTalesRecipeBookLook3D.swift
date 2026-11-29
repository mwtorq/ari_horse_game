import SceneKit
import UIKit

/// Soft HT RecipeBook accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesRecipeBookLook3D {

    static func applyAll(on root: SCNNode) {
        addBookBody(on: root)
        addBookPage(on: root)
        addBookBookmark(on: root)
        addBookPen(on: root)
        addBookNotes(on: root)
        addBookStand(on: root)
        addBookGlasses(on: root)
        addBookHerbs(on: root)
        addBookCloth(on: root)
        addBookCandle(on: root)
        addBookFloor(on: root)
        addBookShadow(on: root)
        polishRecipeBookMaterials(on: root)
    }

    private static func addBookBody(on root: SCNNode) {
        if root.childNode(withName: "htBookBody", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBookBody"
        let p = WorldCoords3D.place(.house)
        let b = GeometryKit3D.recipeBookBody()
        b.position = SCNVector3(p.x + 0.3, 0.15, p.z + 0.9)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addBookPage(on root: SCNNode) {
        if root.childNode(withName: "htBookPage", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBookPage"
        let p = WorldCoords3D.place(.house)
        let pg = GeometryKit3D.recipeBookPage()
        pg.position = SCNVector3(p.x + 0.3, 0.18, p.z + 0.9)
        pg.eulerAngles.x = -0.3
        group.addChildNode(pg)
        root.addChildNode(group)
    }

    private static func addBookBookmark(on root: SCNNode) {
        if root.childNode(withName: "htBookBookmark", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBookBookmark"
        let p = WorldCoords3D.place(.house)
        let m = GeometryKit3D.recipeBookBookmark()
        m.position = SCNVector3(p.x + 0.35, 0.16, p.z + 1.05)
        group.addChildNode(m)
        root.addChildNode(group)
    }

    private static func addBookPen(on root: SCNNode) {
        if root.childNode(withName: "htBookPen", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBookPen"
        let p = WorldCoords3D.place(.house)
        let pen = GeometryKit3D.recipeBookPen()
        pen.position = SCNVector3(p.x + 0.5, 0.15, p.z + 0.95)
        group.addChildNode(pen)
        root.addChildNode(group)
    }

    private static func addBookNotes(on root: SCNNode) {
        if root.childNode(withName: "htBookNotes", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBookNotes"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let n = GeometryKit3D.recipeBookNote(index: i)
            n.position = SCNVector3(p.x + 0.15 + Float(i) * 0.1, 0.1, p.z + 1.05)
            group.addChildNode(n)
        }
        root.addChildNode(group)
    }

    private static func addBookStand(on root: SCNNode) {
        if root.childNode(withName: "htBookStand", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBookStand"
        let p = WorldCoords3D.place(.house)
        let s = GeometryKit3D.recipeBookStand()
        s.position = SCNVector3(p.x + 0.3, 0.08, p.z + 0.9)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addBookGlasses(on root: SCNNode) {
        if root.childNode(withName: "htBookGlasses", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBookGlasses"
        let p = WorldCoords3D.place(.house)
        let g = GeometryKit3D.recipeBookGlasses()
        g.position = SCNVector3(p.x + 0.5, 0.12, p.z + 0.8)
        group.addChildNode(g)
        root.addChildNode(group)
    }

    private static func addBookHerbs(on root: SCNNode) {
        if root.childNode(withName: "htBookHerbs", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBookHerbs"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let h = GeometryKit3D.recipeBookHerb(index: i)
            h.position = SCNVector3(p.x + 0.1 + Float(i) * 0.08, 0.12, p.z + 0.8)
            group.addChildNode(h)
        }
        root.addChildNode(group)
    }

    private static func addBookCloth(on root: SCNNode) {
        if root.childNode(withName: "htBookCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBookCloth"
        let p = WorldCoords3D.place(.house)
        let c = GeometryKit3D.recipeBookCloth()
        c.position = SCNVector3(p.x + 0.3, 0.05, p.z + 0.9)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addBookCandle(on root: SCNNode) {
        if root.childNode(withName: "htBookCandle", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBookCandle"
        let p = WorldCoords3D.place(.house)
        let c = GeometryKit3D.recipeBookCandle()
        c.position = SCNVector3(p.x + 0.55, 0.14, p.z + 0.85)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addBookFloor(on root: SCNNode) {
        if root.childNode(withName: "htBookFloor", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBookFloor"
        let p = WorldCoords3D.place(.house)
        let b = GeometryKit3D.recipeBookFloor()
        b.position = SCNVector3(p.x + 0.3, 0.01, p.z + 0.9)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addBookShadow(on root: SCNNode) {
        if root.childNode(withName: "htBookShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBookShadow"
        let p = WorldCoords3D.place(.house)
        let sh = GeometryKit3D.recipeBookShadow()
        sh.position = SCNVector3(p.x + 0.3, 0.005, p.z + 0.9)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishRecipeBookMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
