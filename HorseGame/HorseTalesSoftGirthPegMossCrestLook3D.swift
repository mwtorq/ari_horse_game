import SceneKit
import UIKit

/// Soft HT SoftGirthPegMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGirthPegMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHVZBlooms(on: root)
        addHVZStems(on: root)
        addHVZLeaves(on: root)
        addHVZBees(on: root)
        addHVZDew(on: root)
        addHVZGrass(on: root)
        addHVZButterfly(on: root)
        addHVZStone(on: root)
        addHVZSoil(on: root)
        addHVZCloth(on: root)
        addHVZBase(on: root)
        addHVZShadow(on: root)
        polishSoftGirthPegMossCrestMaterials(on: root)
    }

    private static func addHVZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHVZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVZBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softGirthPegMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHVZStems(on root: SCNNode) {
        if root.childNode(withName: "htHVZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVZStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softGirthPegMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHVZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHVZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVZLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softGirthPegMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHVZBees(on root: SCNNode) {
        if root.childNode(withName: "htHVZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVZBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softGirthPegMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHVZDew(on root: SCNNode) {
        if root.childNode(withName: "htHVZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVZDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softGirthPegMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHVZGrass(on root: SCNNode) {
        if root.childNode(withName: "htHVZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVZGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softGirthPegMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHVZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHVZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVZButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softGirthPegMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHVZStone(on root: SCNNode) {
        if root.childNode(withName: "htHVZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVZStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softGirthPegMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHVZSoil(on root: SCNNode) {
        if root.childNode(withName: "htHVZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVZSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGirthPegMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHVZCloth(on root: SCNNode) {
        if root.childNode(withName: "htHVZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVZCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGirthPegMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHVZBase(on root: SCNNode) {
        if root.childNode(withName: "htHVZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVZBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGirthPegMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHVZShadow(on root: SCNNode) {
        if root.childNode(withName: "htHVZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVZShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGirthPegMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGirthPegMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
