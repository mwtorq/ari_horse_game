import SceneKit
import UIKit

/// Soft HT SoftNutmegRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNutmegRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAGLBlooms(on: root)
        addAGLStems(on: root)
        addAGLLeaves(on: root)
        addAGLBees(on: root)
        addAGLDew(on: root)
        addAGLGrass(on: root)
        addAGLButterfly(on: root)
        addAGLStone(on: root)
        addAGLSoil(on: root)
        addAGLCloth(on: root)
        addAGLBase(on: root)
        addAGLShadow(on: root)
        polishSoftNutmegRowMossCrestMaterials(on: root)
    }

    private static func addAGLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAGLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGLBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softNutmegRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAGLStems(on root: SCNNode) {
        if root.childNode(withName: "htAGLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGLStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softNutmegRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAGLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAGLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGLLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softNutmegRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAGLBees(on root: SCNNode) {
        if root.childNode(withName: "htAGLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGLBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softNutmegRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAGLDew(on root: SCNNode) {
        if root.childNode(withName: "htAGLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGLDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softNutmegRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAGLGrass(on root: SCNNode) {
        if root.childNode(withName: "htAGLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGLGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softNutmegRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAGLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAGLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGLButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softNutmegRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAGLStone(on root: SCNNode) {
        if root.childNode(withName: "htAGLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGLStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softNutmegRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAGLSoil(on root: SCNNode) {
        if root.childNode(withName: "htAGLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGLSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softNutmegRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAGLCloth(on root: SCNNode) {
        if root.childNode(withName: "htAGLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGLCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softNutmegRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAGLBase(on root: SCNNode) {
        if root.childNode(withName: "htAGLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGLBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softNutmegRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAGLShadow(on root: SCNNode) {
        if root.childNode(withName: "htAGLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGLShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softNutmegRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNutmegRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
