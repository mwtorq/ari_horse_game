import SceneKit
import UIKit

/// Soft HT SoftQuinceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftQuinceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRowBlooms(on: root)
        addRowStems(on: root)
        addRowLeaves(on: root)
        addRowBees(on: root)
        addRowDew(on: root)
        addRowGrass(on: root)
        addRowButterfly(on: root)
        addRowStone(on: root)
        addRowSoil(on: root)
        addRowCloth(on: root)
        addRowBase(on: root)
        addRowShadow(on: root)
        polishSoftQuinceMossCrestMaterials(on: root)
    }

    private static func addRowBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRowBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRowBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softQuinceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRowStems(on root: SCNNode) {
        if root.childNode(withName: "htRowStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRowStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softQuinceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRowLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRowLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRowLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softQuinceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRowBees(on root: SCNNode) {
        if root.childNode(withName: "htRowBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRowBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softQuinceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRowDew(on root: SCNNode) {
        if root.childNode(withName: "htRowDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRowDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softQuinceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRowGrass(on root: SCNNode) {
        if root.childNode(withName: "htRowGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRowGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softQuinceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRowButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRowButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRowButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softQuinceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRowStone(on root: SCNNode) {
        if root.childNode(withName: "htRowStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRowStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softQuinceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRowSoil(on root: SCNNode) {
        if root.childNode(withName: "htRowSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRowSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softQuinceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRowCloth(on root: SCNNode) {
        if root.childNode(withName: "htRowCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRowCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softQuinceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRowBase(on root: SCNNode) {
        if root.childNode(withName: "htRowBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRowBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softQuinceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRowShadow(on root: SCNNode) {
        if root.childNode(withName: "htRowShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRowShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softQuinceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftQuinceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
