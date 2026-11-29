import SceneKit
import UIKit

/// Soft HT SoftNitrileBoxBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNitrileBoxBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGGLBlooms(on: root)
        addGGLStems(on: root)
        addGGLLeaves(on: root)
        addGGLBees(on: root)
        addGGLDew(on: root)
        addGGLGrass(on: root)
        addGGLButterfly(on: root)
        addGGLStone(on: root)
        addGGLSoil(on: root)
        addGGLCloth(on: root)
        addGGLBase(on: root)
        addGGLShadow(on: root)
        polishSoftNitrileBoxBarnMossCrestMaterials(on: root)
    }

    private static func addGGLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGGLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGLBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softNitrileBoxBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGGLStems(on root: SCNNode) {
        if root.childNode(withName: "htGGLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGLStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softNitrileBoxBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGGLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGGLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGLLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softNitrileBoxBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGGLBees(on root: SCNNode) {
        if root.childNode(withName: "htGGLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGLBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softNitrileBoxBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGGLDew(on root: SCNNode) {
        if root.childNode(withName: "htGGLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGLDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softNitrileBoxBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGGLGrass(on root: SCNNode) {
        if root.childNode(withName: "htGGLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGLGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softNitrileBoxBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGGLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGGLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGLButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softNitrileBoxBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGGLStone(on root: SCNNode) {
        if root.childNode(withName: "htGGLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGLStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softNitrileBoxBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGGLSoil(on root: SCNNode) {
        if root.childNode(withName: "htGGLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGLSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNitrileBoxBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGGLCloth(on root: SCNNode) {
        if root.childNode(withName: "htGGLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGLCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNitrileBoxBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGGLBase(on root: SCNNode) {
        if root.childNode(withName: "htGGLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGLBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNitrileBoxBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGGLShadow(on root: SCNNode) {
        if root.childNode(withName: "htGGLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGLShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNitrileBoxBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNitrileBoxBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
