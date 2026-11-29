import SceneKit
import UIKit

/// Soft HT SoftEnglishBridleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEnglishBridleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFINBlooms(on: root)
        addFINStems(on: root)
        addFINLeaves(on: root)
        addFINBees(on: root)
        addFINDew(on: root)
        addFINGrass(on: root)
        addFINButterfly(on: root)
        addFINStone(on: root)
        addFINSoil(on: root)
        addFINCloth(on: root)
        addFINBase(on: root)
        addFINShadow(on: root)
        polishSoftEnglishBridleMossCrestMaterials(on: root)
    }

    private static func addFINBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFINBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFINBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softEnglishBridleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFINStems(on root: SCNNode) {
        if root.childNode(withName: "htFINStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFINStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softEnglishBridleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFINLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFINLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFINLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softEnglishBridleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFINBees(on root: SCNNode) {
        if root.childNode(withName: "htFINBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFINBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softEnglishBridleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFINDew(on root: SCNNode) {
        if root.childNode(withName: "htFINDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFINDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softEnglishBridleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFINGrass(on root: SCNNode) {
        if root.childNode(withName: "htFINGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFINGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softEnglishBridleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFINButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFINButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFINButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softEnglishBridleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFINStone(on root: SCNNode) {
        if root.childNode(withName: "htFINStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFINStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softEnglishBridleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFINSoil(on root: SCNNode) {
        if root.childNode(withName: "htFINSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFINSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softEnglishBridleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFINCloth(on root: SCNNode) {
        if root.childNode(withName: "htFINCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFINCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softEnglishBridleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFINBase(on root: SCNNode) {
        if root.childNode(withName: "htFINBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFINBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softEnglishBridleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFINShadow(on root: SCNNode) {
        if root.childNode(withName: "htFINShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFINShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softEnglishBridleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEnglishBridleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
