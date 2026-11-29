import SceneKit
import UIKit

/// Soft HT SoftVetStockMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftVetStockMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBAKBlooms(on: root)
        addBAKStems(on: root)
        addBAKLeaves(on: root)
        addBAKBees(on: root)
        addBAKDew(on: root)
        addBAKGrass(on: root)
        addBAKButterfly(on: root)
        addBAKStone(on: root)
        addBAKSoil(on: root)
        addBAKCloth(on: root)
        addBAKBase(on: root)
        addBAKShadow(on: root)
        polishSoftVetStockMossCrestMaterials(on: root)
    }

    private static func addBAKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBAKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAKBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softVetStockMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBAKStems(on root: SCNNode) {
        if root.childNode(withName: "htBAKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAKStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softVetStockMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBAKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBAKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAKLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softVetStockMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBAKBees(on root: SCNNode) {
        if root.childNode(withName: "htBAKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAKBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softVetStockMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBAKDew(on root: SCNNode) {
        if root.childNode(withName: "htBAKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAKDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softVetStockMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBAKGrass(on root: SCNNode) {
        if root.childNode(withName: "htBAKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAKGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softVetStockMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBAKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBAKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAKButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softVetStockMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBAKStone(on root: SCNNode) {
        if root.childNode(withName: "htBAKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAKStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softVetStockMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBAKSoil(on root: SCNNode) {
        if root.childNode(withName: "htBAKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAKSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softVetStockMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBAKCloth(on root: SCNNode) {
        if root.childNode(withName: "htBAKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAKCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softVetStockMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBAKBase(on root: SCNNode) {
        if root.childNode(withName: "htBAKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAKBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softVetStockMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBAKShadow(on root: SCNNode) {
        if root.childNode(withName: "htBAKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAKShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softVetStockMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftVetStockMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
