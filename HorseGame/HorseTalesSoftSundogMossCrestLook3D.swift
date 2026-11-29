import SceneKit
import UIKit

/// Soft HT SoftSundogMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSundogMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCpyBlooms(on: root)
        addCpyStems(on: root)
        addCpyLeaves(on: root)
        addCpyBees(on: root)
        addCpyDew(on: root)
        addCpyGrass(on: root)
        addCpyButterfly(on: root)
        addCpyStone(on: root)
        addCpySoil(on: root)
        addCpyCloth(on: root)
        addCpyBase(on: root)
        addCpyShadow(on: root)
        polishSoftSundogMossCrestMaterials(on: root)
    }

    private static func addCpyBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCpyBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpyBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSundogMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCpyStems(on root: SCNNode) {
        if root.childNode(withName: "htCpyStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpyStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSundogMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCpyLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCpyLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpyLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSundogMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCpyBees(on root: SCNNode) {
        if root.childNode(withName: "htCpyBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpyBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSundogMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCpyDew(on root: SCNNode) {
        if root.childNode(withName: "htCpyDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpyDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSundogMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCpyGrass(on root: SCNNode) {
        if root.childNode(withName: "htCpyGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpyGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSundogMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCpyButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCpyButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpyButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSundogMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCpyStone(on root: SCNNode) {
        if root.childNode(withName: "htCpyStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpyStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSundogMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCpySoil(on root: SCNNode) {
        if root.childNode(withName: "htCpySoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpySoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSundogMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCpyCloth(on root: SCNNode) {
        if root.childNode(withName: "htCpyCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpyCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSundogMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCpyBase(on root: SCNNode) {
        if root.childNode(withName: "htCpyBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpyBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSundogMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCpyShadow(on root: SCNNode) {
        if root.childNode(withName: "htCpyShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpyShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSundogMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSundogMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
