import SceneKit
import UIKit

/// Soft HT SoftMirrorStandMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMirrorStandMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDYZBlooms(on: root)
        addDYZStems(on: root)
        addDYZLeaves(on: root)
        addDYZBees(on: root)
        addDYZDew(on: root)
        addDYZGrass(on: root)
        addDYZButterfly(on: root)
        addDYZStone(on: root)
        addDYZSoil(on: root)
        addDYZCloth(on: root)
        addDYZBase(on: root)
        addDYZShadow(on: root)
        polishSoftMirrorStandMossCrestMaterials(on: root)
    }

    private static func addDYZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDYZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYZBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softMirrorStandMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDYZStems(on root: SCNNode) {
        if root.childNode(withName: "htDYZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYZStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softMirrorStandMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDYZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDYZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYZLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softMirrorStandMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDYZBees(on root: SCNNode) {
        if root.childNode(withName: "htDYZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYZBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softMirrorStandMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDYZDew(on root: SCNNode) {
        if root.childNode(withName: "htDYZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYZDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softMirrorStandMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDYZGrass(on root: SCNNode) {
        if root.childNode(withName: "htDYZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYZGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softMirrorStandMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDYZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDYZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYZButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softMirrorStandMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDYZStone(on root: SCNNode) {
        if root.childNode(withName: "htDYZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYZStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softMirrorStandMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDYZSoil(on root: SCNNode) {
        if root.childNode(withName: "htDYZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYZSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMirrorStandMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDYZCloth(on root: SCNNode) {
        if root.childNode(withName: "htDYZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYZCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMirrorStandMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDYZBase(on root: SCNNode) {
        if root.childNode(withName: "htDYZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYZBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMirrorStandMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDYZShadow(on root: SCNNode) {
        if root.childNode(withName: "htDYZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYZShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMirrorStandMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMirrorStandMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
