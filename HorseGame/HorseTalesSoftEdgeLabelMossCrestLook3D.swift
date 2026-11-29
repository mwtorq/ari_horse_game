import SceneKit
import UIKit

/// Soft HT SoftEdgeLabelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEdgeLabelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKJZBlooms(on: root)
        addKJZStems(on: root)
        addKJZLeaves(on: root)
        addKJZBees(on: root)
        addKJZDew(on: root)
        addKJZGrass(on: root)
        addKJZButterfly(on: root)
        addKJZStone(on: root)
        addKJZSoil(on: root)
        addKJZCloth(on: root)
        addKJZBase(on: root)
        addKJZShadow(on: root)
        polishSoftEdgeLabelMossCrestMaterials(on: root)
    }

    private static func addKJZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKJZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJZBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softEdgeLabelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKJZStems(on root: SCNNode) {
        if root.childNode(withName: "htKJZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJZStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softEdgeLabelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKJZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKJZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJZLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softEdgeLabelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKJZBees(on root: SCNNode) {
        if root.childNode(withName: "htKJZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJZBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softEdgeLabelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKJZDew(on root: SCNNode) {
        if root.childNode(withName: "htKJZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJZDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softEdgeLabelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKJZGrass(on root: SCNNode) {
        if root.childNode(withName: "htKJZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJZGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softEdgeLabelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKJZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKJZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJZButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softEdgeLabelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKJZStone(on root: SCNNode) {
        if root.childNode(withName: "htKJZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJZStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softEdgeLabelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKJZSoil(on root: SCNNode) {
        if root.childNode(withName: "htKJZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJZSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEdgeLabelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKJZCloth(on root: SCNNode) {
        if root.childNode(withName: "htKJZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJZCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEdgeLabelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKJZBase(on root: SCNNode) {
        if root.childNode(withName: "htKJZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJZBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEdgeLabelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKJZShadow(on root: SCNNode) {
        if root.childNode(withName: "htKJZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJZShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEdgeLabelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEdgeLabelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
