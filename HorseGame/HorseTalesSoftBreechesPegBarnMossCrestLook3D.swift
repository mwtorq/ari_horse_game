import SceneKit
import UIKit

/// Soft HT SoftBreechesPegBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBreechesPegBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIIDBlooms(on: root)
        addIIDStems(on: root)
        addIIDLeaves(on: root)
        addIIDBees(on: root)
        addIIDDew(on: root)
        addIIDGrass(on: root)
        addIIDButterfly(on: root)
        addIIDStone(on: root)
        addIIDSoil(on: root)
        addIIDCloth(on: root)
        addIIDBase(on: root)
        addIIDShadow(on: root)
        polishSoftBreechesPegBarnMossCrestMaterials(on: root)
    }

    private static func addIIDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIIDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIDBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softBreechesPegBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIIDStems(on root: SCNNode) {
        if root.childNode(withName: "htIIDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIDStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softBreechesPegBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIIDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIIDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIDLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softBreechesPegBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIIDBees(on root: SCNNode) {
        if root.childNode(withName: "htIIDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIDBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softBreechesPegBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIIDDew(on root: SCNNode) {
        if root.childNode(withName: "htIIDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIDDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softBreechesPegBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIIDGrass(on root: SCNNode) {
        if root.childNode(withName: "htIIDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIDGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softBreechesPegBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIIDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIIDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIDButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softBreechesPegBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIIDStone(on root: SCNNode) {
        if root.childNode(withName: "htIIDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIDStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softBreechesPegBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIIDSoil(on root: SCNNode) {
        if root.childNode(withName: "htIIDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIDSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBreechesPegBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIIDCloth(on root: SCNNode) {
        if root.childNode(withName: "htIIDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIDCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBreechesPegBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIIDBase(on root: SCNNode) {
        if root.childNode(withName: "htIIDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIDBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBreechesPegBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIIDShadow(on root: SCNNode) {
        if root.childNode(withName: "htIIDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIDShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBreechesPegBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBreechesPegBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
