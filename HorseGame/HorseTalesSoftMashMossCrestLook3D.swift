import SceneKit
import UIKit

/// Soft HT SoftMashMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMashMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFtiBlooms(on: root)
        addFtiStems(on: root)
        addFtiLeaves(on: root)
        addFtiBees(on: root)
        addFtiDew(on: root)
        addFtiGrass(on: root)
        addFtiButterfly(on: root)
        addFtiStone(on: root)
        addFtiSoil(on: root)
        addFtiCloth(on: root)
        addFtiBase(on: root)
        addFtiShadow(on: root)
        polishSoftMashMossCrestMaterials(on: root)
    }

    private static func addFtiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFtiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFtiBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softMashMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFtiStems(on root: SCNNode) {
        if root.childNode(withName: "htFtiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFtiStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softMashMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFtiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFtiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFtiLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softMashMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFtiBees(on root: SCNNode) {
        if root.childNode(withName: "htFtiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFtiBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softMashMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFtiDew(on root: SCNNode) {
        if root.childNode(withName: "htFtiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFtiDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softMashMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFtiGrass(on root: SCNNode) {
        if root.childNode(withName: "htFtiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFtiGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softMashMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFtiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFtiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFtiButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softMashMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFtiStone(on root: SCNNode) {
        if root.childNode(withName: "htFtiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFtiStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softMashMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFtiSoil(on root: SCNNode) {
        if root.childNode(withName: "htFtiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFtiSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softMashMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFtiCloth(on root: SCNNode) {
        if root.childNode(withName: "htFtiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFtiCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softMashMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFtiBase(on root: SCNNode) {
        if root.childNode(withName: "htFtiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFtiBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softMashMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFtiShadow(on root: SCNNode) {
        if root.childNode(withName: "htFtiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFtiShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softMashMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMashMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
