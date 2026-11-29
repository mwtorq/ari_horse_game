import SceneKit
import UIKit

/// Soft HT SoftSprayTipMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSprayTipMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDIABlooms(on: root)
        addDIAStems(on: root)
        addDIALeaves(on: root)
        addDIABees(on: root)
        addDIADew(on: root)
        addDIAGrass(on: root)
        addDIAButterfly(on: root)
        addDIAStone(on: root)
        addDIASoil(on: root)
        addDIACloth(on: root)
        addDIABase(on: root)
        addDIAShadow(on: root)
        polishSoftSprayTipMossCrestMaterials(on: root)
    }

    private static func addDIABlooms(on root: SCNNode) {
        if root.childNode(withName: "htDIABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIABlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softSprayTipMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDIAStems(on root: SCNNode) {
        if root.childNode(withName: "htDIAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIAStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softSprayTipMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDIALeaves(on root: SCNNode) {
        if root.childNode(withName: "htDIALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIALeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softSprayTipMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDIABees(on root: SCNNode) {
        if root.childNode(withName: "htDIABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIABees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softSprayTipMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDIADew(on root: SCNNode) {
        if root.childNode(withName: "htDIADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIADew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softSprayTipMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDIAGrass(on root: SCNNode) {
        if root.childNode(withName: "htDIAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIAGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softSprayTipMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDIAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDIAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIAButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softSprayTipMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDIAStone(on root: SCNNode) {
        if root.childNode(withName: "htDIAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIAStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softSprayTipMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDIASoil(on root: SCNNode) {
        if root.childNode(withName: "htDIASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIASoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSprayTipMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDIACloth(on root: SCNNode) {
        if root.childNode(withName: "htDIACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIACloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSprayTipMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDIABase(on root: SCNNode) {
        if root.childNode(withName: "htDIABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIABase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSprayTipMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDIAShadow(on root: SCNNode) {
        if root.childNode(withName: "htDIAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIAShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSprayTipMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSprayTipMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
