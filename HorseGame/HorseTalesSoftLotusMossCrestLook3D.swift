import SceneKit
import UIKit

/// Soft HT SoftLotusMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLotusMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKakBlooms(on: root)
        addKakStems(on: root)
        addKakLeaves(on: root)
        addKakBees(on: root)
        addKakDew(on: root)
        addKakGrass(on: root)
        addKakButterfly(on: root)
        addKakStone(on: root)
        addKakSoil(on: root)
        addKakCloth(on: root)
        addKakBase(on: root)
        addKakShadow(on: root)
        polishSoftLotusMossCrestMaterials(on: root)
    }

    private static func addKakBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKakBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKakBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softLotusMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKakStems(on root: SCNNode) {
        if root.childNode(withName: "htKakStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKakStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softLotusMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKakLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKakLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKakLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softLotusMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKakBees(on root: SCNNode) {
        if root.childNode(withName: "htKakBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKakBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softLotusMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKakDew(on root: SCNNode) {
        if root.childNode(withName: "htKakDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKakDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softLotusMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKakGrass(on root: SCNNode) {
        if root.childNode(withName: "htKakGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKakGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softLotusMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKakButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKakButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKakButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softLotusMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKakStone(on root: SCNNode) {
        if root.childNode(withName: "htKakStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKakStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softLotusMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKakSoil(on root: SCNNode) {
        if root.childNode(withName: "htKakSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKakSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLotusMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKakCloth(on root: SCNNode) {
        if root.childNode(withName: "htKakCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKakCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLotusMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKakBase(on root: SCNNode) {
        if root.childNode(withName: "htKakBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKakBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLotusMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKakShadow(on root: SCNNode) {
        if root.childNode(withName: "htKakShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKakShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLotusMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLotusMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
