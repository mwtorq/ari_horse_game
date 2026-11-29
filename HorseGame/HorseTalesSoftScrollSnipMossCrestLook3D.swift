import SceneKit
import UIKit

/// Soft HT SoftScrollSnipMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScrollSnipMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEVRBlooms(on: root)
        addEVRStems(on: root)
        addEVRLeaves(on: root)
        addEVRBees(on: root)
        addEVRDew(on: root)
        addEVRGrass(on: root)
        addEVRButterfly(on: root)
        addEVRStone(on: root)
        addEVRSoil(on: root)
        addEVRCloth(on: root)
        addEVRBase(on: root)
        addEVRShadow(on: root)
        polishSoftScrollSnipMossCrestMaterials(on: root)
    }

    private static func addEVRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEVRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVRBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softScrollSnipMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEVRStems(on root: SCNNode) {
        if root.childNode(withName: "htEVRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVRStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softScrollSnipMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEVRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEVRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVRLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softScrollSnipMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEVRBees(on root: SCNNode) {
        if root.childNode(withName: "htEVRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVRBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softScrollSnipMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEVRDew(on root: SCNNode) {
        if root.childNode(withName: "htEVRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVRDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softScrollSnipMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEVRGrass(on root: SCNNode) {
        if root.childNode(withName: "htEVRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVRGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softScrollSnipMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEVRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEVRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVRButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softScrollSnipMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEVRStone(on root: SCNNode) {
        if root.childNode(withName: "htEVRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVRStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softScrollSnipMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEVRSoil(on root: SCNNode) {
        if root.childNode(withName: "htEVRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVRSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softScrollSnipMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEVRCloth(on root: SCNNode) {
        if root.childNode(withName: "htEVRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVRCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softScrollSnipMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEVRBase(on root: SCNNode) {
        if root.childNode(withName: "htEVRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVRBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softScrollSnipMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEVRShadow(on root: SCNNode) {
        if root.childNode(withName: "htEVRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVRShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softScrollSnipMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScrollSnipMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
