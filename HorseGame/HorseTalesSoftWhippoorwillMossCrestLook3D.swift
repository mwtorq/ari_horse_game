import SceneKit
import UIKit

/// Soft HT SoftWhippoorwillMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWhippoorwillMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBKRBlooms(on: root)
        addBKRStems(on: root)
        addBKRLeaves(on: root)
        addBKRBees(on: root)
        addBKRDew(on: root)
        addBKRGrass(on: root)
        addBKRButterfly(on: root)
        addBKRStone(on: root)
        addBKRSoil(on: root)
        addBKRCloth(on: root)
        addBKRBase(on: root)
        addBKRShadow(on: root)
        polishSoftWhippoorwillMossCrestMaterials(on: root)
    }

    private static func addBKRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBKRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKRBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softWhippoorwillMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBKRStems(on root: SCNNode) {
        if root.childNode(withName: "htBKRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKRStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softWhippoorwillMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBKRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBKRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKRLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softWhippoorwillMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBKRBees(on root: SCNNode) {
        if root.childNode(withName: "htBKRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKRBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softWhippoorwillMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBKRDew(on root: SCNNode) {
        if root.childNode(withName: "htBKRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKRDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softWhippoorwillMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBKRGrass(on root: SCNNode) {
        if root.childNode(withName: "htBKRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKRGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softWhippoorwillMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBKRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBKRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKRButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softWhippoorwillMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBKRStone(on root: SCNNode) {
        if root.childNode(withName: "htBKRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKRStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softWhippoorwillMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBKRSoil(on root: SCNNode) {
        if root.childNode(withName: "htBKRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKRSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWhippoorwillMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBKRCloth(on root: SCNNode) {
        if root.childNode(withName: "htBKRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKRCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWhippoorwillMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBKRBase(on root: SCNNode) {
        if root.childNode(withName: "htBKRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKRBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWhippoorwillMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBKRShadow(on root: SCNNode) {
        if root.childNode(withName: "htBKRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKRShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWhippoorwillMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWhippoorwillMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
