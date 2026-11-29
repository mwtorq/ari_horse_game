import SceneKit
import UIKit

/// Soft HT scarecrow accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesScarecrowLook3D {

    static func applyAll(on root: SCNNode) {
        addFigure(on: root)
        addHat(on: root)
        addCoat(on: root)
        addArms(on: root)
        addPost(on: root)
        addBase(on: root)
        addRibbon(on: root)
        addCrows(on: root)
        addSign(on: root)
        addPumpkin(on: root)
        addGloves(on: root)
        addBoots(on: root)
        polishScarecrowMaterials(on: root)


    }
    private static func addFigure(on root: SCNNode) {
        if root.childNode(withName: "htScarecrow", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htScarecrow"
        let p = WorldCoords3D.place(.frankGarden)
        let fig = GeometryKit3D.scarecrowFigure()
        fig.position = SCNVector3(p.x - 2.0, 0, p.z - 4.0)
        group.addChildNode(fig)
        root.addChildNode(group)


    }
    private static func addHat(on root: SCNNode) {
        if root.childNode(withName: "htScareHat", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htScareHat"
        let p = WorldCoords3D.place(.frankGarden)
        let hat = GeometryKit3D.scarecrowHat()
        hat.position = SCNVector3(p.x - 2.0, 2.1, p.z - 4.0)
        group.addChildNode(hat)
        root.addChildNode(group)


    }
    private static func addCoat(on root: SCNNode) {
        if root.childNode(withName: "htScareCoat", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htScareCoat"
        let p = WorldCoords3D.place(.frankGarden)
        let coat = GeometryKit3D.scarecrowCoat()
        coat.position = SCNVector3(p.x - 2.0, 1.2, p.z - 4.0)
        group.addChildNode(coat)
        root.addChildNode(group)


    }
    private static func addArms(on root: SCNNode) {
        if root.childNode(withName: "htScareArms", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htScareArms"
        let p = WorldCoords3D.place(.frankGarden)
        let arms = GeometryKit3D.scarecrowArms()
        arms.position = SCNVector3(p.x - 2.0, 1.5, p.z - 4.0)
        group.addChildNode(arms)
        root.addChildNode(group)


    }
    private static func addPost(on root: SCNNode) {
        if root.childNode(withName: "htScarePost", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htScarePost"
        let p = WorldCoords3D.place(.frankGarden)
        let post = GeometryKit3D.scarecrowPost()
        post.position = SCNVector3(p.x - 2.0, 0, p.z - 4.0)
        group.addChildNode(post)
        root.addChildNode(group)


    }
    private static func addBase(on root: SCNNode) {
        if root.childNode(withName: "htScareBase", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htScareBase"
        let p = WorldCoords3D.place(.frankGarden)
        let base = GeometryKit3D.scarecrowBaseMound()
        base.position = SCNVector3(p.x - 2.0, 0, p.z - 4.0)
        group.addChildNode(base)
        root.addChildNode(group)


    }
    private static func addRibbon(on root: SCNNode) {
        if root.childNode(withName: "htScareRibbon", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htScareRibbon"
        let p = WorldCoords3D.place(.frankGarden)
        let r = GeometryKit3D.scarecrowRibbon()
        r.position = SCNVector3(p.x - 1.6, 1.5, p.z - 4.0)
        group.addChildNode(r)
        root.addChildNode(group)


    }
    private static func addCrows(on root: SCNNode) {
        if root.childNode(withName: "htScareCrows", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htScareCrows"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let c = GeometryKit3D.scarecrowAccentCrow(index: i)
            c.position = SCNVector3(p.x - 1.5 + Float(i) * 1.2, 0.15, p.z - 3.5)
            group.addChildNode(c)
        }
        root.addChildNode(group)


    }
    private static func addSign(on root: SCNNode) {
        if root.childNode(withName: "htScareSign", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htScareSign"
        let p = WorldCoords3D.place(.frankGarden)
        let s = GeometryKit3D.scarecrowGardenSign()
        s.position = SCNVector3(p.x - 2.8, 0, p.z - 3.5)
        group.addChildNode(s)
        root.addChildNode(group)


    }
    private static func addPumpkin(on root: SCNNode) {
        if root.childNode(withName: "htScarePumpkin", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htScarePumpkin"
        let p = WorldCoords3D.place(.frankGarden)
        let pk = GeometryKit3D.scarecrowPumpkin()
        pk.position = SCNVector3(p.x - 2.5, 0, p.z - 4.5)
        group.addChildNode(pk)
        root.addChildNode(group)


    }
    private static func addGloves(on root: SCNNode) {
        if root.childNode(withName: "htScareGloves", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htScareGloves"
        let p = WorldCoords3D.place(.frankGarden)
        let g = GeometryKit3D.scarecrowGloves()
        g.position = SCNVector3(p.x - 1.4, 1.45, p.z - 4.0)
        group.addChildNode(g)
        root.addChildNode(group)


    }
    private static func addBoots(on root: SCNNode) {
        if root.childNode(withName: "htScareBoots", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htScareBoots"
        let p = WorldCoords3D.place(.frankGarden)
        let b = GeometryKit3D.scarecrowBoots()
        b.position = SCNVector3(p.x - 2.0, 0.1, p.z - 4.0)
        group.addChildNode(b)
        root.addChildNode(group)


    }
    private static func polishScarecrowMaterials(on root: SCNNode) {
        let names = [
            "htScarecrow", "htScareHat", "htScareCoat", "htScareArms",
            "htScarePost", "htScareBase", "htScareRibbon", "htScareCrows",
            "htScareSign", "htScarePumpkin", "htScareGloves", "htScareBoots",
        ]
        for name in names {
            guard let node = root.childNode(withName: name, recursively: false) else { continue }
            node.enumerateChildNodes { child, _ in
                guard let geo = child.geometry else { return }
                for mat in geo.materials {
                    mat.roughness.contents = NSNumber(value: 0.9)
                    mat.metalness.contents = NSNumber(value: 0.04)
                }
            }
        }
    }
}
