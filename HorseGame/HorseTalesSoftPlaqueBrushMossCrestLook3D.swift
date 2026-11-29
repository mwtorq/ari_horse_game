import SceneKit
import UIKit

/// Soft HT SoftPlaqueBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPlaqueBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIXSBlooms(on: root)
        addIXSStems(on: root)
        addIXSLeaves(on: root)
        addIXSBees(on: root)
        addIXSDew(on: root)
        addIXSGrass(on: root)
        addIXSButterfly(on: root)
        addIXSStone(on: root)
        addIXSSoil(on: root)
        addIXSCloth(on: root)
        addIXSBase(on: root)
        addIXSShadow(on: root)
        polishSoftPlaqueBrushMossCrestMaterials(on: root)
    }

    private static func addIXSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIXSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXSBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softPlaqueBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIXSStems(on root: SCNNode) {
        if root.childNode(withName: "htIXSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXSStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softPlaqueBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIXSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIXSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXSLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softPlaqueBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIXSBees(on root: SCNNode) {
        if root.childNode(withName: "htIXSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXSBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softPlaqueBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIXSDew(on root: SCNNode) {
        if root.childNode(withName: "htIXSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXSDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softPlaqueBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIXSGrass(on root: SCNNode) {
        if root.childNode(withName: "htIXSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXSGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softPlaqueBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIXSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIXSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXSButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softPlaqueBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIXSStone(on root: SCNNode) {
        if root.childNode(withName: "htIXSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXSStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softPlaqueBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIXSSoil(on root: SCNNode) {
        if root.childNode(withName: "htIXSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXSSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPlaqueBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIXSCloth(on root: SCNNode) {
        if root.childNode(withName: "htIXSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXSCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPlaqueBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIXSBase(on root: SCNNode) {
        if root.childNode(withName: "htIXSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXSBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPlaqueBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIXSShadow(on root: SCNNode) {
        if root.childNode(withName: "htIXSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXSShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPlaqueBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPlaqueBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
