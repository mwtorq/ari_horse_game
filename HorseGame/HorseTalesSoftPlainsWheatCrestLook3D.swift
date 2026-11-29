import SceneKit
import UIKit

/// Soft HT SoftPlainsWheatCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPlainsWheatCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPlwBlooms(on: root)
        addPlwStems(on: root)
        addPlwLeaves(on: root)
        addPlwBees(on: root)
        addPlwDew(on: root)
        addPlwGrass(on: root)
        addPlwButterfly(on: root)
        addPlwStone(on: root)
        addPlwSoil(on: root)
        addPlwCloth(on: root)
        addPlwBase(on: root)
        addPlwShadow(on: root)
        polishSoftPlainsWheatCrestMaterials(on: root)
    }

    private static func addPlwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPlwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlwBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPlainsWheatCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPlwStems(on root: SCNNode) {
        if root.childNode(withName: "htPlwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlwStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPlainsWheatCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPlwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPlwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlwLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPlainsWheatCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPlwBees(on root: SCNNode) {
        if root.childNode(withName: "htPlwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlwBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPlainsWheatCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPlwDew(on root: SCNNode) {
        if root.childNode(withName: "htPlwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlwDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPlainsWheatCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPlwGrass(on root: SCNNode) {
        if root.childNode(withName: "htPlwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlwGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPlainsWheatCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPlwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPlwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlwButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPlainsWheatCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPlwStone(on root: SCNNode) {
        if root.childNode(withName: "htPlwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlwStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPlainsWheatCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPlwSoil(on root: SCNNode) {
        if root.childNode(withName: "htPlwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlwSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPlainsWheatCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPlwCloth(on root: SCNNode) {
        if root.childNode(withName: "htPlwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlwCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPlainsWheatCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPlwBase(on root: SCNNode) {
        if root.childNode(withName: "htPlwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlwBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPlainsWheatCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPlwShadow(on root: SCNNode) {
        if root.childNode(withName: "htPlwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlwShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPlainsWheatCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPlainsWheatCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
