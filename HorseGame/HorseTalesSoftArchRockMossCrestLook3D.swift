import SceneKit
import UIKit

/// Soft HT SoftArchRockMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftArchRockMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addOueBlooms(on: root)
        addOueStems(on: root)
        addOueLeaves(on: root)
        addOueBees(on: root)
        addOueDew(on: root)
        addOueGrass(on: root)
        addOueButterfly(on: root)
        addOueStone(on: root)
        addOueSoil(on: root)
        addOueCloth(on: root)
        addOueBase(on: root)
        addOueShadow(on: root)
        polishSoftArchRockMossCrestMaterials(on: root)
    }

    private static func addOueBlooms(on root: SCNNode) {
        if root.childNode(withName: "htOueBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOueBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softArchRockMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOueStems(on root: SCNNode) {
        if root.childNode(withName: "htOueStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOueStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softArchRockMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOueLeaves(on root: SCNNode) {
        if root.childNode(withName: "htOueLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOueLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softArchRockMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addOueBees(on root: SCNNode) {
        if root.childNode(withName: "htOueBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOueBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softArchRockMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOueDew(on root: SCNNode) {
        if root.childNode(withName: "htOueDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOueDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softArchRockMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addOueGrass(on root: SCNNode) {
        if root.childNode(withName: "htOueGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOueGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softArchRockMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addOueButterfly(on root: SCNNode) {
        if root.childNode(withName: "htOueButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOueButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softArchRockMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOueStone(on root: SCNNode) {
        if root.childNode(withName: "htOueStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOueStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softArchRockMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOueSoil(on root: SCNNode) {
        if root.childNode(withName: "htOueSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOueSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softArchRockMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOueCloth(on root: SCNNode) {
        if root.childNode(withName: "htOueCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOueCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softArchRockMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOueBase(on root: SCNNode) {
        if root.childNode(withName: "htOueBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOueBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softArchRockMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOueShadow(on root: SCNNode) {
        if root.childNode(withName: "htOueShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOueShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softArchRockMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftArchRockMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
