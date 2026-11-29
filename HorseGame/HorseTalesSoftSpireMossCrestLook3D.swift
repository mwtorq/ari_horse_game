import SceneKit
import UIKit

/// Soft HT SoftSpireMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpireMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLueBlooms(on: root)
        addLueStems(on: root)
        addLueLeaves(on: root)
        addLueBees(on: root)
        addLueDew(on: root)
        addLueGrass(on: root)
        addLueButterfly(on: root)
        addLueStone(on: root)
        addLueSoil(on: root)
        addLueCloth(on: root)
        addLueBase(on: root)
        addLueShadow(on: root)
        polishSoftSpireMossCrestMaterials(on: root)
    }

    private static func addLueBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLueBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLueBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpireMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLueStems(on root: SCNNode) {
        if root.childNode(withName: "htLueStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLueStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpireMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLueLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLueLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLueLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpireMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLueBees(on root: SCNNode) {
        if root.childNode(withName: "htLueBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLueBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpireMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLueDew(on root: SCNNode) {
        if root.childNode(withName: "htLueDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLueDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpireMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLueGrass(on root: SCNNode) {
        if root.childNode(withName: "htLueGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLueGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpireMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLueButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLueButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLueButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpireMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLueStone(on root: SCNNode) {
        if root.childNode(withName: "htLueStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLueStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpireMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLueSoil(on root: SCNNode) {
        if root.childNode(withName: "htLueSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLueSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSpireMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLueCloth(on root: SCNNode) {
        if root.childNode(withName: "htLueCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLueCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSpireMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLueBase(on root: SCNNode) {
        if root.childNode(withName: "htLueBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLueBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSpireMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLueShadow(on root: SCNNode) {
        if root.childNode(withName: "htLueShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLueShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSpireMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpireMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
