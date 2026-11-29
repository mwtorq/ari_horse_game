import SceneKit
import UIKit

/// Soft HT SoftMartingaleFleeceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMartingaleFleeceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHYRBlooms(on: root)
        addHYRStems(on: root)
        addHYRLeaves(on: root)
        addHYRBees(on: root)
        addHYRDew(on: root)
        addHYRGrass(on: root)
        addHYRButterfly(on: root)
        addHYRStone(on: root)
        addHYRSoil(on: root)
        addHYRCloth(on: root)
        addHYRBase(on: root)
        addHYRShadow(on: root)
        polishSoftMartingaleFleeceMossCrestMaterials(on: root)
    }

    private static func addHYRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHYRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYRBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softMartingaleFleeceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHYRStems(on root: SCNNode) {
        if root.childNode(withName: "htHYRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYRStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softMartingaleFleeceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHYRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHYRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYRLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softMartingaleFleeceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHYRBees(on root: SCNNode) {
        if root.childNode(withName: "htHYRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYRBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softMartingaleFleeceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHYRDew(on root: SCNNode) {
        if root.childNode(withName: "htHYRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYRDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softMartingaleFleeceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHYRGrass(on root: SCNNode) {
        if root.childNode(withName: "htHYRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYRGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softMartingaleFleeceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHYRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHYRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYRButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softMartingaleFleeceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHYRStone(on root: SCNNode) {
        if root.childNode(withName: "htHYRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYRStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softMartingaleFleeceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHYRSoil(on root: SCNNode) {
        if root.childNode(withName: "htHYRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYRSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMartingaleFleeceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHYRCloth(on root: SCNNode) {
        if root.childNode(withName: "htHYRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYRCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMartingaleFleeceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHYRBase(on root: SCNNode) {
        if root.childNode(withName: "htHYRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYRBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMartingaleFleeceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHYRShadow(on root: SCNNode) {
        if root.childNode(withName: "htHYRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYRShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMartingaleFleeceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMartingaleFleeceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
