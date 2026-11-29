import SceneKit
import UIKit

/// Soft HT ThistleCrown accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesThistleCrownLook3D {

    static func applyAll(on root: SCNNode) {
        addThcBlooms(on: root)
        addThcStems(on: root)
        addThcLeaves(on: root)
        addThcBees(on: root)
        addThcDew(on: root)
        addThcGrass(on: root)
        addThcButterfly(on: root)
        addThcStone(on: root)
        addThcSoil(on: root)
        addThcCloth(on: root)
        addThcBase(on: root)
        addThcShadow(on: root)
        polishThistleCrownMaterials(on: root)
    }

    private static func addThcBlooms(on root: SCNNode) {
        if root.childNode(withName: "htThcBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThcBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.thistleCrownBloom(index: i)
            b.position = SCNVector3(p.x + 0.7 + Float(i % 4) * 0.12, 0.28, p.z + -0.25 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addThcStems(on root: SCNNode) {
        if root.childNode(withName: "htThcStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThcStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.thistleCrownStem(index: i)
            st.position = SCNVector3(p.x + 0.7 + Float(i % 4) * 0.12, 0.14, p.z + -0.25 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addThcLeaves(on root: SCNNode) {
        if root.childNode(withName: "htThcLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThcLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.thistleCrownLeaf(index: i)
            l.position = SCNVector3(p.x + 0.6499999999999999 + Float(i) * 0.12, 0.31000000000000005, p.z + -0.3)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addThcBees(on root: SCNNode) {
        if root.childNode(withName: "htThcBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThcBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.thistleCrownBee(index: i)
            b.position = SCNVector3(p.x + 0.7999999999999999 + Float(i) * 0.12, 0.38, p.z + -0.15)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addThcDew(on root: SCNNode) {
        if root.childNode(withName: "htThcDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThcDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.thistleCrownDew(index: i)
            d.position = SCNVector3(p.x + 0.75 + Float(i) * 0.08, 0.16, p.z + -0.2)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addThcGrass(on root: SCNNode) {
        if root.childNode(withName: "htThcGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThcGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.thistleCrownGrass(index: i)
            g.position = SCNVector3(p.x + 0.6 + Float(i) * 0.1, 0.30000000000000004, p.z + -0.35)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addThcButterfly(on root: SCNNode) {
        if root.childNode(withName: "htThcButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThcButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.thistleCrownButterfly(index: i)
            b.position = SCNVector3(p.x + 0.85 + Float(i) * 0.2, 0.44, p.z + -0.1)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addThcStone(on root: SCNNode) {
        if root.childNode(withName: "htThcStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThcStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.thistleCrownStone(index: i)
            st.position = SCNVector3(p.x + 0.5499999999999999 + Float(i) * 0.18, 0.05, p.z + -0.1)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addThcSoil(on root: SCNNode) {
        if root.childNode(withName: "htThcSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThcSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let so = GeometryKit3D.thistleCrownSoil()
        so.position = SCNVector3(p.x + 0.85, 0.03, p.z + -0.2)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addThcCloth(on root: SCNNode) {
        if root.childNode(withName: "htThcCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThcCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let c = GeometryKit3D.thistleCrownCloth()
        c.position = SCNVector3(p.x + 0.85, 0.04, p.z + -0.2)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addThcBase(on root: SCNNode) {
        if root.childNode(withName: "htThcBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThcBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let b = GeometryKit3D.thistleCrownBase()
        b.position = SCNVector3(p.x + 0.85, 0.01, p.z + -0.2)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addThcShadow(on root: SCNNode) {
        if root.childNode(withName: "htThcShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThcShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let sh = GeometryKit3D.thistleCrownShadow()
        sh.position = SCNVector3(p.x + 0.85, 0.005, p.z + -0.2)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishThistleCrownMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
