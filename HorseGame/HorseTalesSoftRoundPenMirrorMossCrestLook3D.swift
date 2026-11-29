import SceneKit
import UIKit

/// Soft HT SoftRoundPenMirrorMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRoundPenMirrorMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHCABlooms(on: root)
        addHCAStems(on: root)
        addHCALeaves(on: root)
        addHCABees(on: root)
        addHCADew(on: root)
        addHCAGrass(on: root)
        addHCAButterfly(on: root)
        addHCAStone(on: root)
        addHCASoil(on: root)
        addHCACloth(on: root)
        addHCABase(on: root)
        addHCAShadow(on: root)
        polishSoftRoundPenMirrorMossCrestMaterials(on: root)
    }

    private static func addHCABlooms(on root: SCNNode) {
        if root.childNode(withName: "htHCABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCABlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRoundPenMirrorMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHCAStems(on root: SCNNode) {
        if root.childNode(withName: "htHCAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCAStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRoundPenMirrorMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHCALeaves(on root: SCNNode) {
        if root.childNode(withName: "htHCALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCALeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRoundPenMirrorMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHCABees(on root: SCNNode) {
        if root.childNode(withName: "htHCABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCABees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRoundPenMirrorMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHCADew(on root: SCNNode) {
        if root.childNode(withName: "htHCADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCADew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRoundPenMirrorMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHCAGrass(on root: SCNNode) {
        if root.childNode(withName: "htHCAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCAGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRoundPenMirrorMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHCAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHCAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCAButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRoundPenMirrorMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHCAStone(on root: SCNNode) {
        if root.childNode(withName: "htHCAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCAStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRoundPenMirrorMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHCASoil(on root: SCNNode) {
        if root.childNode(withName: "htHCASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCASoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRoundPenMirrorMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHCACloth(on root: SCNNode) {
        if root.childNode(withName: "htHCACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCACloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRoundPenMirrorMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHCABase(on root: SCNNode) {
        if root.childNode(withName: "htHCABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCABase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRoundPenMirrorMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHCAShadow(on root: SCNNode) {
        if root.childNode(withName: "htHCAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCAShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRoundPenMirrorMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRoundPenMirrorMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
