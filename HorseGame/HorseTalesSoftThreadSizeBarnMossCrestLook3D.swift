import SceneKit
import UIKit

/// Soft HT SoftThreadSizeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftThreadSizeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJYZBlooms(on: root)
        addJYZStems(on: root)
        addJYZLeaves(on: root)
        addJYZBees(on: root)
        addJYZDew(on: root)
        addJYZGrass(on: root)
        addJYZButterfly(on: root)
        addJYZStone(on: root)
        addJYZSoil(on: root)
        addJYZCloth(on: root)
        addJYZBase(on: root)
        addJYZShadow(on: root)
        polishSoftThreadSizeBarnMossCrestMaterials(on: root)
    }

    private static func addJYZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJYZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYZBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softThreadSizeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJYZStems(on root: SCNNode) {
        if root.childNode(withName: "htJYZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYZStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softThreadSizeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJYZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJYZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYZLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softThreadSizeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJYZBees(on root: SCNNode) {
        if root.childNode(withName: "htJYZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYZBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softThreadSizeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJYZDew(on root: SCNNode) {
        if root.childNode(withName: "htJYZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYZDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softThreadSizeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJYZGrass(on root: SCNNode) {
        if root.childNode(withName: "htJYZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYZGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softThreadSizeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJYZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJYZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYZButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softThreadSizeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJYZStone(on root: SCNNode) {
        if root.childNode(withName: "htJYZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYZStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softThreadSizeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJYZSoil(on root: SCNNode) {
        if root.childNode(withName: "htJYZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYZSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softThreadSizeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJYZCloth(on root: SCNNode) {
        if root.childNode(withName: "htJYZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYZCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softThreadSizeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJYZBase(on root: SCNNode) {
        if root.childNode(withName: "htJYZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYZBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softThreadSizeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJYZShadow(on root: SCNNode) {
        if root.childNode(withName: "htJYZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYZShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softThreadSizeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftThreadSizeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
