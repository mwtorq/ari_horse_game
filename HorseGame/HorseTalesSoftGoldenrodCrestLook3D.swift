import SceneKit
import UIKit

/// Soft HT SoftGoldenrodCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGoldenrodCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGrcBlooms(on: root)
        addGrcStems(on: root)
        addGrcLeaves(on: root)
        addGrcBees(on: root)
        addGrcDew(on: root)
        addGrcGrass(on: root)
        addGrcButterfly(on: root)
        addGrcStone(on: root)
        addGrcSoil(on: root)
        addGrcCloth(on: root)
        addGrcBase(on: root)
        addGrcShadow(on: root)
        polishSoftGoldenrodCrestMaterials(on: root)
    }

    private static func addGrcBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGrcBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrcBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softGoldenrodCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGrcStems(on root: SCNNode) {
        if root.childNode(withName: "htGrcStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrcStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softGoldenrodCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGrcLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGrcLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrcLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softGoldenrodCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGrcBees(on root: SCNNode) {
        if root.childNode(withName: "htGrcBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrcBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softGoldenrodCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGrcDew(on root: SCNNode) {
        if root.childNode(withName: "htGrcDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrcDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softGoldenrodCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGrcGrass(on root: SCNNode) {
        if root.childNode(withName: "htGrcGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrcGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softGoldenrodCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGrcButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGrcButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrcButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softGoldenrodCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGrcStone(on root: SCNNode) {
        if root.childNode(withName: "htGrcStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrcStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softGoldenrodCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGrcSoil(on root: SCNNode) {
        if root.childNode(withName: "htGrcSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrcSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGoldenrodCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGrcCloth(on root: SCNNode) {
        if root.childNode(withName: "htGrcCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrcCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGoldenrodCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGrcBase(on root: SCNNode) {
        if root.childNode(withName: "htGrcBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrcBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGoldenrodCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGrcShadow(on root: SCNNode) {
        if root.childNode(withName: "htGrcShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrcShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGoldenrodCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGoldenrodCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
