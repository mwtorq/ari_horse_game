import SceneKit
import UIKit

/// Soft HT SoftTaillightBagMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTaillightBagMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addERVBlooms(on: root)
        addERVStems(on: root)
        addERVLeaves(on: root)
        addERVBees(on: root)
        addERVDew(on: root)
        addERVGrass(on: root)
        addERVButterfly(on: root)
        addERVStone(on: root)
        addERVSoil(on: root)
        addERVCloth(on: root)
        addERVBase(on: root)
        addERVShadow(on: root)
        polishSoftTaillightBagMossCrestMaterials(on: root)
    }

    private static func addERVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htERVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERVBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTaillightBagMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addERVStems(on root: SCNNode) {
        if root.childNode(withName: "htERVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERVStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTaillightBagMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addERVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htERVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERVLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTaillightBagMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addERVBees(on root: SCNNode) {
        if root.childNode(withName: "htERVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERVBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTaillightBagMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addERVDew(on root: SCNNode) {
        if root.childNode(withName: "htERVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERVDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTaillightBagMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addERVGrass(on root: SCNNode) {
        if root.childNode(withName: "htERVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERVGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTaillightBagMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addERVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htERVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERVButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTaillightBagMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addERVStone(on root: SCNNode) {
        if root.childNode(withName: "htERVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERVStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTaillightBagMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addERVSoil(on root: SCNNode) {
        if root.childNode(withName: "htERVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERVSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTaillightBagMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addERVCloth(on root: SCNNode) {
        if root.childNode(withName: "htERVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERVCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTaillightBagMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addERVBase(on root: SCNNode) {
        if root.childNode(withName: "htERVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERVBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTaillightBagMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addERVShadow(on root: SCNNode) {
        if root.childNode(withName: "htERVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERVShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTaillightBagMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTaillightBagMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
