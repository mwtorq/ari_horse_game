import SceneKit
import UIKit

/// Soft HT SoftStableDrainMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStableDrainMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGRFBlooms(on: root)
        addGRFStems(on: root)
        addGRFLeaves(on: root)
        addGRFBees(on: root)
        addGRFDew(on: root)
        addGRFGrass(on: root)
        addGRFButterfly(on: root)
        addGRFStone(on: root)
        addGRFSoil(on: root)
        addGRFCloth(on: root)
        addGRFBase(on: root)
        addGRFShadow(on: root)
        polishSoftStableDrainMossCrestMaterials(on: root)
    }

    private static func addGRFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGRFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRFBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softStableDrainMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGRFStems(on root: SCNNode) {
        if root.childNode(withName: "htGRFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRFStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softStableDrainMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGRFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGRFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRFLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softStableDrainMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGRFBees(on root: SCNNode) {
        if root.childNode(withName: "htGRFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRFBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softStableDrainMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGRFDew(on root: SCNNode) {
        if root.childNode(withName: "htGRFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRFDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softStableDrainMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGRFGrass(on root: SCNNode) {
        if root.childNode(withName: "htGRFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRFGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softStableDrainMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGRFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGRFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRFButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softStableDrainMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGRFStone(on root: SCNNode) {
        if root.childNode(withName: "htGRFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRFStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softStableDrainMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGRFSoil(on root: SCNNode) {
        if root.childNode(withName: "htGRFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRFSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStableDrainMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGRFCloth(on root: SCNNode) {
        if root.childNode(withName: "htGRFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRFCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStableDrainMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGRFBase(on root: SCNNode) {
        if root.childNode(withName: "htGRFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRFBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStableDrainMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGRFShadow(on root: SCNNode) {
        if root.childNode(withName: "htGRFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRFShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStableDrainMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStableDrainMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
