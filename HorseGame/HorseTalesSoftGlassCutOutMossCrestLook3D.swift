import SceneKit
import UIKit

/// Soft HT SoftGlassCutOutMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGlassCutOutMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addESNBlooms(on: root)
        addESNStems(on: root)
        addESNLeaves(on: root)
        addESNBees(on: root)
        addESNDew(on: root)
        addESNGrass(on: root)
        addESNButterfly(on: root)
        addESNStone(on: root)
        addESNSoil(on: root)
        addESNCloth(on: root)
        addESNBase(on: root)
        addESNShadow(on: root)
        polishSoftGlassCutOutMossCrestMaterials(on: root)
    }

    private static func addESNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htESNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESNBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softGlassCutOutMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addESNStems(on root: SCNNode) {
        if root.childNode(withName: "htESNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESNStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softGlassCutOutMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addESNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htESNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESNLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softGlassCutOutMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addESNBees(on root: SCNNode) {
        if root.childNode(withName: "htESNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESNBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softGlassCutOutMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addESNDew(on root: SCNNode) {
        if root.childNode(withName: "htESNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESNDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softGlassCutOutMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addESNGrass(on root: SCNNode) {
        if root.childNode(withName: "htESNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESNGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softGlassCutOutMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addESNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htESNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESNButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softGlassCutOutMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addESNStone(on root: SCNNode) {
        if root.childNode(withName: "htESNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESNStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softGlassCutOutMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addESNSoil(on root: SCNNode) {
        if root.childNode(withName: "htESNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESNSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGlassCutOutMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addESNCloth(on root: SCNNode) {
        if root.childNode(withName: "htESNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESNCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGlassCutOutMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addESNBase(on root: SCNNode) {
        if root.childNode(withName: "htESNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESNBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGlassCutOutMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addESNShadow(on root: SCNNode) {
        if root.childNode(withName: "htESNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESNShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGlassCutOutMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGlassCutOutMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
