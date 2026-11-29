import SceneKit
import UIKit

/// Soft HT SoftCrochetFlyMaskMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrochetFlyMaskMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFGLBlooms(on: root)
        addFGLStems(on: root)
        addFGLLeaves(on: root)
        addFGLBees(on: root)
        addFGLDew(on: root)
        addFGLGrass(on: root)
        addFGLButterfly(on: root)
        addFGLStone(on: root)
        addFGLSoil(on: root)
        addFGLCloth(on: root)
        addFGLBase(on: root)
        addFGLShadow(on: root)
        polishSoftCrochetFlyMaskMossCrestMaterials(on: root)
    }

    private static func addFGLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFGLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGLBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrochetFlyMaskMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFGLStems(on root: SCNNode) {
        if root.childNode(withName: "htFGLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGLStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrochetFlyMaskMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFGLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFGLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGLLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrochetFlyMaskMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFGLBees(on root: SCNNode) {
        if root.childNode(withName: "htFGLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGLBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrochetFlyMaskMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFGLDew(on root: SCNNode) {
        if root.childNode(withName: "htFGLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGLDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrochetFlyMaskMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFGLGrass(on root: SCNNode) {
        if root.childNode(withName: "htFGLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGLGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrochetFlyMaskMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFGLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFGLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGLButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrochetFlyMaskMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFGLStone(on root: SCNNode) {
        if root.childNode(withName: "htFGLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGLStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrochetFlyMaskMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFGLSoil(on root: SCNNode) {
        if root.childNode(withName: "htFGLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGLSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCrochetFlyMaskMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFGLCloth(on root: SCNNode) {
        if root.childNode(withName: "htFGLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGLCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCrochetFlyMaskMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFGLBase(on root: SCNNode) {
        if root.childNode(withName: "htFGLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGLBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCrochetFlyMaskMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFGLShadow(on root: SCNNode) {
        if root.childNode(withName: "htFGLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGLShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCrochetFlyMaskMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrochetFlyMaskMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
