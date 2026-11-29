import SceneKit
import UIKit

/// Soft HT SoftFarrierMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFarrierMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addQtiBlooms(on: root)
        addQtiStems(on: root)
        addQtiLeaves(on: root)
        addQtiBees(on: root)
        addQtiDew(on: root)
        addQtiGrass(on: root)
        addQtiButterfly(on: root)
        addQtiStone(on: root)
        addQtiSoil(on: root)
        addQtiCloth(on: root)
        addQtiBase(on: root)
        addQtiShadow(on: root)
        polishSoftFarrierMossCrestMaterials(on: root)
    }

    private static func addQtiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htQtiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQtiBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFarrierMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQtiStems(on root: SCNNode) {
        if root.childNode(withName: "htQtiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQtiStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFarrierMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQtiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htQtiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQtiLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFarrierMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addQtiBees(on root: SCNNode) {
        if root.childNode(withName: "htQtiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQtiBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFarrierMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQtiDew(on root: SCNNode) {
        if root.childNode(withName: "htQtiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQtiDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFarrierMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addQtiGrass(on root: SCNNode) {
        if root.childNode(withName: "htQtiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQtiGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFarrierMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addQtiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htQtiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQtiButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFarrierMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQtiStone(on root: SCNNode) {
        if root.childNode(withName: "htQtiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQtiStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFarrierMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQtiSoil(on root: SCNNode) {
        if root.childNode(withName: "htQtiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQtiSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFarrierMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQtiCloth(on root: SCNNode) {
        if root.childNode(withName: "htQtiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQtiCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFarrierMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQtiBase(on root: SCNNode) {
        if root.childNode(withName: "htQtiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQtiBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFarrierMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQtiShadow(on root: SCNNode) {
        if root.childNode(withName: "htQtiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQtiShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFarrierMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFarrierMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
