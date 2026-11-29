import SceneKit
import UIKit

/// Soft HT SoftButteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftButteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDueBlooms(on: root)
        addDueStems(on: root)
        addDueLeaves(on: root)
        addDueBees(on: root)
        addDueDew(on: root)
        addDueGrass(on: root)
        addDueButterfly(on: root)
        addDueStone(on: root)
        addDueSoil(on: root)
        addDueCloth(on: root)
        addDueBase(on: root)
        addDueShadow(on: root)
        polishSoftButteMossCrestMaterials(on: root)
    }

    private static func addDueBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDueBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDueBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softButteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDueStems(on root: SCNNode) {
        if root.childNode(withName: "htDueStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDueStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softButteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDueLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDueLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDueLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softButteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDueBees(on root: SCNNode) {
        if root.childNode(withName: "htDueBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDueBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softButteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDueDew(on root: SCNNode) {
        if root.childNode(withName: "htDueDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDueDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softButteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDueGrass(on root: SCNNode) {
        if root.childNode(withName: "htDueGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDueGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softButteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDueButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDueButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDueButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softButteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDueStone(on root: SCNNode) {
        if root.childNode(withName: "htDueStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDueStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softButteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDueSoil(on root: SCNNode) {
        if root.childNode(withName: "htDueSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDueSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softButteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDueCloth(on root: SCNNode) {
        if root.childNode(withName: "htDueCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDueCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softButteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDueBase(on root: SCNNode) {
        if root.childNode(withName: "htDueBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDueBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softButteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDueShadow(on root: SCNNode) {
        if root.childNode(withName: "htDueShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDueShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softButteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftButteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
