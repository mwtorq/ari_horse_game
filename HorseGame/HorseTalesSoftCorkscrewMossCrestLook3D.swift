import SceneKit
import UIKit

/// Soft HT SoftCorkscrewMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCorkscrewMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addXbuBlooms(on: root)
        addXbuStems(on: root)
        addXbuLeaves(on: root)
        addXbuBees(on: root)
        addXbuDew(on: root)
        addXbuGrass(on: root)
        addXbuButterfly(on: root)
        addXbuStone(on: root)
        addXbuSoil(on: root)
        addXbuCloth(on: root)
        addXbuBase(on: root)
        addXbuShadow(on: root)
        polishSoftCorkscrewMossCrestMaterials(on: root)
    }

    private static func addXbuBlooms(on root: SCNNode) {
        if root.childNode(withName: "htXbuBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXbuBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softCorkscrewMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXbuStems(on root: SCNNode) {
        if root.childNode(withName: "htXbuStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXbuStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softCorkscrewMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXbuLeaves(on root: SCNNode) {
        if root.childNode(withName: "htXbuLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXbuLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softCorkscrewMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addXbuBees(on root: SCNNode) {
        if root.childNode(withName: "htXbuBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXbuBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softCorkscrewMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXbuDew(on root: SCNNode) {
        if root.childNode(withName: "htXbuDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXbuDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softCorkscrewMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addXbuGrass(on root: SCNNode) {
        if root.childNode(withName: "htXbuGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXbuGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softCorkscrewMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addXbuButterfly(on root: SCNNode) {
        if root.childNode(withName: "htXbuButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXbuButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softCorkscrewMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXbuStone(on root: SCNNode) {
        if root.childNode(withName: "htXbuStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXbuStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softCorkscrewMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXbuSoil(on root: SCNNode) {
        if root.childNode(withName: "htXbuSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXbuSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCorkscrewMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXbuCloth(on root: SCNNode) {
        if root.childNode(withName: "htXbuCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXbuCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCorkscrewMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXbuBase(on root: SCNNode) {
        if root.childNode(withName: "htXbuBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXbuBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCorkscrewMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXbuShadow(on root: SCNNode) {
        if root.childNode(withName: "htXbuShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXbuShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCorkscrewMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCorkscrewMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
