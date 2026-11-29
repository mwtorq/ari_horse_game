import SceneKit
import UIKit

/// Soft HT SoftHoofMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHoofMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRtiBlooms(on: root)
        addRtiStems(on: root)
        addRtiLeaves(on: root)
        addRtiBees(on: root)
        addRtiDew(on: root)
        addRtiGrass(on: root)
        addRtiButterfly(on: root)
        addRtiStone(on: root)
        addRtiSoil(on: root)
        addRtiCloth(on: root)
        addRtiBase(on: root)
        addRtiShadow(on: root)
        polishSoftHoofMossCrestMaterials(on: root)
    }

    private static func addRtiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRtiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRtiBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHoofMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRtiStems(on root: SCNNode) {
        if root.childNode(withName: "htRtiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRtiStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHoofMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRtiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRtiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRtiLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHoofMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRtiBees(on root: SCNNode) {
        if root.childNode(withName: "htRtiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRtiBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHoofMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRtiDew(on root: SCNNode) {
        if root.childNode(withName: "htRtiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRtiDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHoofMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRtiGrass(on root: SCNNode) {
        if root.childNode(withName: "htRtiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRtiGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHoofMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRtiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRtiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRtiButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHoofMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRtiStone(on root: SCNNode) {
        if root.childNode(withName: "htRtiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRtiStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHoofMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRtiSoil(on root: SCNNode) {
        if root.childNode(withName: "htRtiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRtiSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHoofMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRtiCloth(on root: SCNNode) {
        if root.childNode(withName: "htRtiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRtiCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHoofMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRtiBase(on root: SCNNode) {
        if root.childNode(withName: "htRtiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRtiBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHoofMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRtiShadow(on root: SCNNode) {
        if root.childNode(withName: "htRtiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRtiShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHoofMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHoofMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
