import SceneKit
import UIKit

/// Soft HT SoftClipMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftClipMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPtiBlooms(on: root)
        addPtiStems(on: root)
        addPtiLeaves(on: root)
        addPtiBees(on: root)
        addPtiDew(on: root)
        addPtiGrass(on: root)
        addPtiButterfly(on: root)
        addPtiStone(on: root)
        addPtiSoil(on: root)
        addPtiCloth(on: root)
        addPtiBase(on: root)
        addPtiShadow(on: root)
        polishSoftClipMossCrestMaterials(on: root)
    }

    private static func addPtiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPtiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPtiBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softClipMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPtiStems(on root: SCNNode) {
        if root.childNode(withName: "htPtiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPtiStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softClipMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPtiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPtiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPtiLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softClipMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPtiBees(on root: SCNNode) {
        if root.childNode(withName: "htPtiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPtiBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softClipMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPtiDew(on root: SCNNode) {
        if root.childNode(withName: "htPtiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPtiDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softClipMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPtiGrass(on root: SCNNode) {
        if root.childNode(withName: "htPtiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPtiGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softClipMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPtiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPtiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPtiButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softClipMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPtiStone(on root: SCNNode) {
        if root.childNode(withName: "htPtiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPtiStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softClipMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPtiSoil(on root: SCNNode) {
        if root.childNode(withName: "htPtiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPtiSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softClipMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPtiCloth(on root: SCNNode) {
        if root.childNode(withName: "htPtiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPtiCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softClipMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPtiBase(on root: SCNNode) {
        if root.childNode(withName: "htPtiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPtiBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softClipMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPtiShadow(on root: SCNNode) {
        if root.childNode(withName: "htPtiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPtiShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softClipMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftClipMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
