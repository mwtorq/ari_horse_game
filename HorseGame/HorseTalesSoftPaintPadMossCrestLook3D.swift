import SceneKit
import UIKit

/// Soft HT SoftPaintPadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPaintPadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDHSBlooms(on: root)
        addDHSStems(on: root)
        addDHSLeaves(on: root)
        addDHSBees(on: root)
        addDHSDew(on: root)
        addDHSGrass(on: root)
        addDHSButterfly(on: root)
        addDHSStone(on: root)
        addDHSSoil(on: root)
        addDHSCloth(on: root)
        addDHSBase(on: root)
        addDHSShadow(on: root)
        polishSoftPaintPadMossCrestMaterials(on: root)
    }

    private static func addDHSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDHSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHSBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softPaintPadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDHSStems(on root: SCNNode) {
        if root.childNode(withName: "htDHSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHSStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softPaintPadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDHSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDHSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHSLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softPaintPadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDHSBees(on root: SCNNode) {
        if root.childNode(withName: "htDHSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHSBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softPaintPadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDHSDew(on root: SCNNode) {
        if root.childNode(withName: "htDHSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHSDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softPaintPadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDHSGrass(on root: SCNNode) {
        if root.childNode(withName: "htDHSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHSGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softPaintPadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDHSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDHSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHSButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softPaintPadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDHSStone(on root: SCNNode) {
        if root.childNode(withName: "htDHSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHSStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softPaintPadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDHSSoil(on root: SCNNode) {
        if root.childNode(withName: "htDHSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHSSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPaintPadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDHSCloth(on root: SCNNode) {
        if root.childNode(withName: "htDHSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHSCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPaintPadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDHSBase(on root: SCNNode) {
        if root.childNode(withName: "htDHSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHSBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPaintPadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDHSShadow(on root: SCNNode) {
        if root.childNode(withName: "htDHSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHSShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPaintPadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPaintPadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
