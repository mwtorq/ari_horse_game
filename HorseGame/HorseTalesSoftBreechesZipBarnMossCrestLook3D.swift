import SceneKit
import UIKit

/// Soft HT SoftBreechesZipBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBreechesZipBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIHNBlooms(on: root)
        addIHNStems(on: root)
        addIHNLeaves(on: root)
        addIHNBees(on: root)
        addIHNDew(on: root)
        addIHNGrass(on: root)
        addIHNButterfly(on: root)
        addIHNStone(on: root)
        addIHNSoil(on: root)
        addIHNCloth(on: root)
        addIHNBase(on: root)
        addIHNShadow(on: root)
        polishSoftBreechesZipBarnMossCrestMaterials(on: root)
    }

    private static func addIHNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIHNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHNBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBreechesZipBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIHNStems(on root: SCNNode) {
        if root.childNode(withName: "htIHNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHNStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBreechesZipBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIHNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIHNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHNLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBreechesZipBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIHNBees(on root: SCNNode) {
        if root.childNode(withName: "htIHNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHNBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBreechesZipBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIHNDew(on root: SCNNode) {
        if root.childNode(withName: "htIHNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHNDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBreechesZipBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIHNGrass(on root: SCNNode) {
        if root.childNode(withName: "htIHNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHNGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBreechesZipBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIHNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIHNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHNButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBreechesZipBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIHNStone(on root: SCNNode) {
        if root.childNode(withName: "htIHNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHNStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBreechesZipBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIHNSoil(on root: SCNNode) {
        if root.childNode(withName: "htIHNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHNSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBreechesZipBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIHNCloth(on root: SCNNode) {
        if root.childNode(withName: "htIHNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHNCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBreechesZipBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIHNBase(on root: SCNNode) {
        if root.childNode(withName: "htIHNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHNBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBreechesZipBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIHNShadow(on root: SCNNode) {
        if root.childNode(withName: "htIHNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHNShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBreechesZipBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBreechesZipBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
