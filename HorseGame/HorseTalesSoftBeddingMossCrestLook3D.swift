import SceneKit
import UIKit

/// Soft HT SoftBeddingMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBeddingMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addItiBlooms(on: root)
        addItiStems(on: root)
        addItiLeaves(on: root)
        addItiBees(on: root)
        addItiDew(on: root)
        addItiGrass(on: root)
        addItiButterfly(on: root)
        addItiStone(on: root)
        addItiSoil(on: root)
        addItiCloth(on: root)
        addItiBase(on: root)
        addItiShadow(on: root)
        polishSoftBeddingMossCrestMaterials(on: root)
    }

    private static func addItiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htItiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htItiBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBeddingMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addItiStems(on root: SCNNode) {
        if root.childNode(withName: "htItiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htItiStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBeddingMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addItiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htItiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htItiLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBeddingMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addItiBees(on root: SCNNode) {
        if root.childNode(withName: "htItiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htItiBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBeddingMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addItiDew(on root: SCNNode) {
        if root.childNode(withName: "htItiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htItiDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBeddingMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addItiGrass(on root: SCNNode) {
        if root.childNode(withName: "htItiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htItiGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBeddingMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addItiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htItiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htItiButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBeddingMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addItiStone(on root: SCNNode) {
        if root.childNode(withName: "htItiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htItiStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBeddingMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addItiSoil(on root: SCNNode) {
        if root.childNode(withName: "htItiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htItiSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBeddingMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addItiCloth(on root: SCNNode) {
        if root.childNode(withName: "htItiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htItiCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBeddingMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addItiBase(on root: SCNNode) {
        if root.childNode(withName: "htItiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htItiBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBeddingMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addItiShadow(on root: SCNNode) {
        if root.childNode(withName: "htItiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htItiShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBeddingMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBeddingMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
