import SceneKit
import UIKit

/// Soft HT SoftSharpTailLekMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSharpTailLekMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBNRBlooms(on: root)
        addBNRStems(on: root)
        addBNRLeaves(on: root)
        addBNRBees(on: root)
        addBNRDew(on: root)
        addBNRGrass(on: root)
        addBNRButterfly(on: root)
        addBNRStone(on: root)
        addBNRSoil(on: root)
        addBNRCloth(on: root)
        addBNRBase(on: root)
        addBNRShadow(on: root)
        polishSoftSharpTailLekMossCrestMaterials(on: root)
    }

    private static func addBNRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBNRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNRBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softSharpTailLekMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBNRStems(on root: SCNNode) {
        if root.childNode(withName: "htBNRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNRStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softSharpTailLekMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBNRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBNRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNRLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softSharpTailLekMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBNRBees(on root: SCNNode) {
        if root.childNode(withName: "htBNRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNRBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softSharpTailLekMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBNRDew(on root: SCNNode) {
        if root.childNode(withName: "htBNRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNRDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softSharpTailLekMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBNRGrass(on root: SCNNode) {
        if root.childNode(withName: "htBNRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNRGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softSharpTailLekMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBNRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBNRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNRButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softSharpTailLekMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBNRStone(on root: SCNNode) {
        if root.childNode(withName: "htBNRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNRStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softSharpTailLekMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBNRSoil(on root: SCNNode) {
        if root.childNode(withName: "htBNRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNRSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSharpTailLekMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBNRCloth(on root: SCNNode) {
        if root.childNode(withName: "htBNRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNRCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSharpTailLekMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBNRBase(on root: SCNNode) {
        if root.childNode(withName: "htBNRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNRBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSharpTailLekMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBNRShadow(on root: SCNNode) {
        if root.childNode(withName: "htBNRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNRShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSharpTailLekMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSharpTailLekMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
