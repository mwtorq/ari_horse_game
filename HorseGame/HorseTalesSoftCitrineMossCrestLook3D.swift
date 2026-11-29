import SceneKit
import UIKit

/// Soft HT SoftCitrineMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCitrineMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addXbqBlooms(on: root)
        addXbqStems(on: root)
        addXbqLeaves(on: root)
        addXbqBees(on: root)
        addXbqDew(on: root)
        addXbqGrass(on: root)
        addXbqButterfly(on: root)
        addXbqStone(on: root)
        addXbqSoil(on: root)
        addXbqCloth(on: root)
        addXbqBase(on: root)
        addXbqShadow(on: root)
        polishSoftCitrineMossCrestMaterials(on: root)
    }

    private static func addXbqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htXbqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXbqBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softCitrineMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXbqStems(on root: SCNNode) {
        if root.childNode(withName: "htXbqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXbqStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softCitrineMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXbqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htXbqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXbqLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softCitrineMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addXbqBees(on root: SCNNode) {
        if root.childNode(withName: "htXbqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXbqBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softCitrineMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXbqDew(on root: SCNNode) {
        if root.childNode(withName: "htXbqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXbqDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softCitrineMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addXbqGrass(on root: SCNNode) {
        if root.childNode(withName: "htXbqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXbqGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softCitrineMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addXbqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htXbqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXbqButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softCitrineMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXbqStone(on root: SCNNode) {
        if root.childNode(withName: "htXbqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXbqStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softCitrineMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXbqSoil(on root: SCNNode) {
        if root.childNode(withName: "htXbqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXbqSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCitrineMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXbqCloth(on root: SCNNode) {
        if root.childNode(withName: "htXbqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXbqCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCitrineMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXbqBase(on root: SCNNode) {
        if root.childNode(withName: "htXbqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXbqBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCitrineMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXbqShadow(on root: SCNNode) {
        if root.childNode(withName: "htXbqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXbqShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCitrineMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCitrineMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
