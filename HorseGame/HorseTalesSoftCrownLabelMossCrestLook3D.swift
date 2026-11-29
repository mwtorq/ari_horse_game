import SceneKit
import UIKit

/// Soft HT SoftCrownLabelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrownLabelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJGLBlooms(on: root)
        addJGLStems(on: root)
        addJGLLeaves(on: root)
        addJGLBees(on: root)
        addJGLDew(on: root)
        addJGLGrass(on: root)
        addJGLButterfly(on: root)
        addJGLStone(on: root)
        addJGLSoil(on: root)
        addJGLCloth(on: root)
        addJGLBase(on: root)
        addJGLShadow(on: root)
        polishSoftCrownLabelMossCrestMaterials(on: root)
    }

    private static func addJGLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJGLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGLBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrownLabelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJGLStems(on root: SCNNode) {
        if root.childNode(withName: "htJGLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGLStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrownLabelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJGLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJGLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGLLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrownLabelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJGLBees(on root: SCNNode) {
        if root.childNode(withName: "htJGLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGLBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrownLabelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJGLDew(on root: SCNNode) {
        if root.childNode(withName: "htJGLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGLDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrownLabelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJGLGrass(on root: SCNNode) {
        if root.childNode(withName: "htJGLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGLGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrownLabelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJGLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJGLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGLButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrownLabelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJGLStone(on root: SCNNode) {
        if root.childNode(withName: "htJGLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGLStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrownLabelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJGLSoil(on root: SCNNode) {
        if root.childNode(withName: "htJGLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGLSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCrownLabelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJGLCloth(on root: SCNNode) {
        if root.childNode(withName: "htJGLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGLCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCrownLabelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJGLBase(on root: SCNNode) {
        if root.childNode(withName: "htJGLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGLBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCrownLabelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJGLShadow(on root: SCNNode) {
        if root.childNode(withName: "htJGLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGLShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCrownLabelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrownLabelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
