import SceneKit
import UIKit

/// Soft HT SoftTieBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTieBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addILLBlooms(on: root)
        addILLStems(on: root)
        addILLLeaves(on: root)
        addILLBees(on: root)
        addILLDew(on: root)
        addILLGrass(on: root)
        addILLButterfly(on: root)
        addILLStone(on: root)
        addILLSoil(on: root)
        addILLCloth(on: root)
        addILLBase(on: root)
        addILLShadow(on: root)
        polishSoftTieBrushMossCrestMaterials(on: root)
    }

    private static func addILLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htILLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILLBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softTieBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addILLStems(on root: SCNNode) {
        if root.childNode(withName: "htILLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILLStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softTieBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addILLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htILLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILLLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softTieBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addILLBees(on root: SCNNode) {
        if root.childNode(withName: "htILLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILLBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softTieBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addILLDew(on root: SCNNode) {
        if root.childNode(withName: "htILLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILLDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softTieBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addILLGrass(on root: SCNNode) {
        if root.childNode(withName: "htILLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILLGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softTieBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addILLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htILLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILLButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softTieBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addILLStone(on root: SCNNode) {
        if root.childNode(withName: "htILLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILLStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softTieBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addILLSoil(on root: SCNNode) {
        if root.childNode(withName: "htILLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILLSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTieBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addILLCloth(on root: SCNNode) {
        if root.childNode(withName: "htILLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILLCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTieBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addILLBase(on root: SCNNode) {
        if root.childNode(withName: "htILLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILLBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTieBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addILLShadow(on root: SCNNode) {
        if root.childNode(withName: "htILLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILLShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTieBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTieBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
