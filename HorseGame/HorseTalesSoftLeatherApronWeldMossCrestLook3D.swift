import SceneKit
import UIKit

/// Soft HT SoftLeatherApronWeldMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLeatherApronWeldMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEHRBlooms(on: root)
        addEHRStems(on: root)
        addEHRLeaves(on: root)
        addEHRBees(on: root)
        addEHRDew(on: root)
        addEHRGrass(on: root)
        addEHRButterfly(on: root)
        addEHRStone(on: root)
        addEHRSoil(on: root)
        addEHRCloth(on: root)
        addEHRBase(on: root)
        addEHRShadow(on: root)
        polishSoftLeatherApronWeldMossCrestMaterials(on: root)
    }

    private static func addEHRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEHRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHRBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softLeatherApronWeldMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEHRStems(on root: SCNNode) {
        if root.childNode(withName: "htEHRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHRStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softLeatherApronWeldMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEHRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEHRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHRLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softLeatherApronWeldMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEHRBees(on root: SCNNode) {
        if root.childNode(withName: "htEHRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHRBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softLeatherApronWeldMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEHRDew(on root: SCNNode) {
        if root.childNode(withName: "htEHRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHRDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softLeatherApronWeldMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEHRGrass(on root: SCNNode) {
        if root.childNode(withName: "htEHRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHRGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softLeatherApronWeldMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEHRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEHRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHRButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softLeatherApronWeldMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEHRStone(on root: SCNNode) {
        if root.childNode(withName: "htEHRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHRStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softLeatherApronWeldMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEHRSoil(on root: SCNNode) {
        if root.childNode(withName: "htEHRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHRSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLeatherApronWeldMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEHRCloth(on root: SCNNode) {
        if root.childNode(withName: "htEHRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHRCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLeatherApronWeldMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEHRBase(on root: SCNNode) {
        if root.childNode(withName: "htEHRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHRBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLeatherApronWeldMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEHRShadow(on root: SCNNode) {
        if root.childNode(withName: "htEHRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHRShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLeatherApronWeldMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLeatherApronWeldMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
