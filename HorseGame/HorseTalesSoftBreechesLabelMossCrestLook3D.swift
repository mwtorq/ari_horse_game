import SceneKit
import UIKit

/// Soft HT SoftBreechesLabelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBreechesLabelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIHYBlooms(on: root)
        addIHYStems(on: root)
        addIHYLeaves(on: root)
        addIHYBees(on: root)
        addIHYDew(on: root)
        addIHYGrass(on: root)
        addIHYButterfly(on: root)
        addIHYStone(on: root)
        addIHYSoil(on: root)
        addIHYCloth(on: root)
        addIHYBase(on: root)
        addIHYShadow(on: root)
        polishSoftBreechesLabelMossCrestMaterials(on: root)
    }

    private static func addIHYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIHYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHYBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBreechesLabelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIHYStems(on root: SCNNode) {
        if root.childNode(withName: "htIHYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHYStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBreechesLabelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIHYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIHYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHYLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBreechesLabelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIHYBees(on root: SCNNode) {
        if root.childNode(withName: "htIHYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHYBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBreechesLabelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIHYDew(on root: SCNNode) {
        if root.childNode(withName: "htIHYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHYDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBreechesLabelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIHYGrass(on root: SCNNode) {
        if root.childNode(withName: "htIHYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHYGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBreechesLabelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIHYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIHYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHYButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBreechesLabelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIHYStone(on root: SCNNode) {
        if root.childNode(withName: "htIHYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHYStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBreechesLabelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIHYSoil(on root: SCNNode) {
        if root.childNode(withName: "htIHYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHYSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBreechesLabelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIHYCloth(on root: SCNNode) {
        if root.childNode(withName: "htIHYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHYCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBreechesLabelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIHYBase(on root: SCNNode) {
        if root.childNode(withName: "htIHYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHYBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBreechesLabelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIHYShadow(on root: SCNNode) {
        if root.childNode(withName: "htIHYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHYShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBreechesLabelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBreechesLabelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
