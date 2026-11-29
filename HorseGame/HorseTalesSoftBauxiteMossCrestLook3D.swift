import SceneKit
import UIKit

/// Soft HT SoftBauxiteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBauxiteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMqiBlooms(on: root)
        addMqiStems(on: root)
        addMqiLeaves(on: root)
        addMqiBees(on: root)
        addMqiDew(on: root)
        addMqiGrass(on: root)
        addMqiButterfly(on: root)
        addMqiStone(on: root)
        addMqiSoil(on: root)
        addMqiCloth(on: root)
        addMqiBase(on: root)
        addMqiShadow(on: root)
        polishSoftBauxiteMossCrestMaterials(on: root)
    }

    private static func addMqiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMqiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMqiBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBauxiteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMqiStems(on root: SCNNode) {
        if root.childNode(withName: "htMqiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMqiStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBauxiteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMqiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMqiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMqiLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBauxiteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMqiBees(on root: SCNNode) {
        if root.childNode(withName: "htMqiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMqiBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBauxiteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMqiDew(on root: SCNNode) {
        if root.childNode(withName: "htMqiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMqiDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBauxiteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMqiGrass(on root: SCNNode) {
        if root.childNode(withName: "htMqiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMqiGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBauxiteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMqiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMqiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMqiButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBauxiteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMqiStone(on root: SCNNode) {
        if root.childNode(withName: "htMqiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMqiStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBauxiteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMqiSoil(on root: SCNNode) {
        if root.childNode(withName: "htMqiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMqiSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBauxiteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMqiCloth(on root: SCNNode) {
        if root.childNode(withName: "htMqiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMqiCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBauxiteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMqiBase(on root: SCNNode) {
        if root.childNode(withName: "htMqiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMqiBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBauxiteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMqiShadow(on root: SCNNode) {
        if root.childNode(withName: "htMqiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMqiShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBauxiteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBauxiteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
