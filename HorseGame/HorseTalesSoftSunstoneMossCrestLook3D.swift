import SceneKit
import UIKit

/// Soft HT SoftSunstoneMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSunstoneMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLjaBlooms(on: root)
        addLjaStems(on: root)
        addLjaLeaves(on: root)
        addLjaBees(on: root)
        addLjaDew(on: root)
        addLjaGrass(on: root)
        addLjaButterfly(on: root)
        addLjaStone(on: root)
        addLjaSoil(on: root)
        addLjaCloth(on: root)
        addLjaBase(on: root)
        addLjaShadow(on: root)
        polishSoftSunstoneMossCrestMaterials(on: root)
    }

    private static func addLjaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLjaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLjaBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSunstoneMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLjaStems(on root: SCNNode) {
        if root.childNode(withName: "htLjaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLjaStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSunstoneMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLjaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLjaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLjaLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSunstoneMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLjaBees(on root: SCNNode) {
        if root.childNode(withName: "htLjaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLjaBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSunstoneMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLjaDew(on root: SCNNode) {
        if root.childNode(withName: "htLjaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLjaDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSunstoneMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLjaGrass(on root: SCNNode) {
        if root.childNode(withName: "htLjaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLjaGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSunstoneMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLjaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLjaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLjaButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSunstoneMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLjaStone(on root: SCNNode) {
        if root.childNode(withName: "htLjaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLjaStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSunstoneMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLjaSoil(on root: SCNNode) {
        if root.childNode(withName: "htLjaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLjaSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSunstoneMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLjaCloth(on root: SCNNode) {
        if root.childNode(withName: "htLjaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLjaCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSunstoneMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLjaBase(on root: SCNNode) {
        if root.childNode(withName: "htLjaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLjaBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSunstoneMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLjaShadow(on root: SCNNode) {
        if root.childNode(withName: "htLjaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLjaShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSunstoneMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSunstoneMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
