import SceneKit
import UIKit

/// Soft HT SoftChapsSnapBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChapsSnapBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIGLBlooms(on: root)
        addIGLStems(on: root)
        addIGLLeaves(on: root)
        addIGLBees(on: root)
        addIGLDew(on: root)
        addIGLGrass(on: root)
        addIGLButterfly(on: root)
        addIGLStone(on: root)
        addIGLSoil(on: root)
        addIGLCloth(on: root)
        addIGLBase(on: root)
        addIGLShadow(on: root)
        polishSoftChapsSnapBarnMossCrestMaterials(on: root)
    }

    private static func addIGLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIGLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGLBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softChapsSnapBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIGLStems(on root: SCNNode) {
        if root.childNode(withName: "htIGLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGLStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softChapsSnapBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIGLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIGLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGLLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softChapsSnapBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIGLBees(on root: SCNNode) {
        if root.childNode(withName: "htIGLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGLBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softChapsSnapBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIGLDew(on root: SCNNode) {
        if root.childNode(withName: "htIGLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGLDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softChapsSnapBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIGLGrass(on root: SCNNode) {
        if root.childNode(withName: "htIGLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGLGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softChapsSnapBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIGLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIGLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGLButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softChapsSnapBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIGLStone(on root: SCNNode) {
        if root.childNode(withName: "htIGLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGLStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softChapsSnapBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIGLSoil(on root: SCNNode) {
        if root.childNode(withName: "htIGLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGLSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softChapsSnapBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIGLCloth(on root: SCNNode) {
        if root.childNode(withName: "htIGLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGLCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softChapsSnapBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIGLBase(on root: SCNNode) {
        if root.childNode(withName: "htIGLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGLBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softChapsSnapBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIGLShadow(on root: SCNNode) {
        if root.childNode(withName: "htIGLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGLShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softChapsSnapBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChapsSnapBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
