import SceneKit
import UIKit

/// Soft HT SoftBadgeClothMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBadgeClothMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJMNBlooms(on: root)
        addJMNStems(on: root)
        addJMNLeaves(on: root)
        addJMNBees(on: root)
        addJMNDew(on: root)
        addJMNGrass(on: root)
        addJMNButterfly(on: root)
        addJMNStone(on: root)
        addJMNSoil(on: root)
        addJMNCloth(on: root)
        addJMNBase(on: root)
        addJMNShadow(on: root)
        polishSoftBadgeClothMossCrestMaterials(on: root)
    }

    private static func addJMNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJMNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMNBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softBadgeClothMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJMNStems(on root: SCNNode) {
        if root.childNode(withName: "htJMNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMNStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softBadgeClothMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJMNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJMNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMNLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softBadgeClothMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJMNBees(on root: SCNNode) {
        if root.childNode(withName: "htJMNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMNBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softBadgeClothMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJMNDew(on root: SCNNode) {
        if root.childNode(withName: "htJMNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMNDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softBadgeClothMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJMNGrass(on root: SCNNode) {
        if root.childNode(withName: "htJMNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMNGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softBadgeClothMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJMNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJMNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMNButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softBadgeClothMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJMNStone(on root: SCNNode) {
        if root.childNode(withName: "htJMNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMNStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softBadgeClothMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJMNSoil(on root: SCNNode) {
        if root.childNode(withName: "htJMNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMNSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBadgeClothMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJMNCloth(on root: SCNNode) {
        if root.childNode(withName: "htJMNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMNCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBadgeClothMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJMNBase(on root: SCNNode) {
        if root.childNode(withName: "htJMNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMNBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBadgeClothMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJMNShadow(on root: SCNNode) {
        if root.childNode(withName: "htJMNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMNShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBadgeClothMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBadgeClothMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
