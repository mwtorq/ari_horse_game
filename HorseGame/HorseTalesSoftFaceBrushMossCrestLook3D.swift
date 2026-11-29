import SceneKit
import UIKit

/// Soft HT SoftFaceBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFaceBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBCABlooms(on: root)
        addBCAStems(on: root)
        addBCALeaves(on: root)
        addBCABees(on: root)
        addBCADew(on: root)
        addBCAGrass(on: root)
        addBCAButterfly(on: root)
        addBCAStone(on: root)
        addBCASoil(on: root)
        addBCACloth(on: root)
        addBCABase(on: root)
        addBCAShadow(on: root)
        polishSoftFaceBrushMossCrestMaterials(on: root)
    }

    private static func addBCABlooms(on root: SCNNode) {
        if root.childNode(withName: "htBCABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCABlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFaceBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBCAStems(on root: SCNNode) {
        if root.childNode(withName: "htBCAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCAStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFaceBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBCALeaves(on root: SCNNode) {
        if root.childNode(withName: "htBCALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCALeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFaceBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBCABees(on root: SCNNode) {
        if root.childNode(withName: "htBCABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCABees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFaceBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBCADew(on root: SCNNode) {
        if root.childNode(withName: "htBCADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCADew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFaceBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBCAGrass(on root: SCNNode) {
        if root.childNode(withName: "htBCAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCAGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFaceBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBCAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBCAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCAButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFaceBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBCAStone(on root: SCNNode) {
        if root.childNode(withName: "htBCAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCAStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFaceBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBCASoil(on root: SCNNode) {
        if root.childNode(withName: "htBCASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCASoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFaceBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBCACloth(on root: SCNNode) {
        if root.childNode(withName: "htBCACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCACloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFaceBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBCABase(on root: SCNNode) {
        if root.childNode(withName: "htBCABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCABase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFaceBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBCAShadow(on root: SCNNode) {
        if root.childNode(withName: "htBCAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCAShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFaceBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFaceBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
