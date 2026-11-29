import SceneKit
import UIKit

/// Soft HT SoftAbrasiveSawMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAbrasiveSawMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEWLBlooms(on: root)
        addEWLStems(on: root)
        addEWLLeaves(on: root)
        addEWLBees(on: root)
        addEWLDew(on: root)
        addEWLGrass(on: root)
        addEWLButterfly(on: root)
        addEWLStone(on: root)
        addEWLSoil(on: root)
        addEWLCloth(on: root)
        addEWLBase(on: root)
        addEWLShadow(on: root)
        polishSoftAbrasiveSawMossCrestMaterials(on: root)
    }

    private static func addEWLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEWLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWLBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softAbrasiveSawMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEWLStems(on root: SCNNode) {
        if root.childNode(withName: "htEWLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWLStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softAbrasiveSawMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEWLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEWLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWLLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softAbrasiveSawMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEWLBees(on root: SCNNode) {
        if root.childNode(withName: "htEWLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWLBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softAbrasiveSawMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEWLDew(on root: SCNNode) {
        if root.childNode(withName: "htEWLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWLDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softAbrasiveSawMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEWLGrass(on root: SCNNode) {
        if root.childNode(withName: "htEWLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWLGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softAbrasiveSawMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEWLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEWLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWLButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softAbrasiveSawMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEWLStone(on root: SCNNode) {
        if root.childNode(withName: "htEWLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWLStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softAbrasiveSawMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEWLSoil(on root: SCNNode) {
        if root.childNode(withName: "htEWLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWLSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAbrasiveSawMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEWLCloth(on root: SCNNode) {
        if root.childNode(withName: "htEWLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWLCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAbrasiveSawMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEWLBase(on root: SCNNode) {
        if root.childNode(withName: "htEWLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWLBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAbrasiveSawMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEWLShadow(on root: SCNNode) {
        if root.childNode(withName: "htEWLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWLShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAbrasiveSawMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAbrasiveSawMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
