import SceneKit
import UIKit

/// Soft HT SoftTufaMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTufaMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addUsjBlooms(on: root)
        addUsjStems(on: root)
        addUsjLeaves(on: root)
        addUsjBees(on: root)
        addUsjDew(on: root)
        addUsjGrass(on: root)
        addUsjButterfly(on: root)
        addUsjStone(on: root)
        addUsjSoil(on: root)
        addUsjCloth(on: root)
        addUsjBase(on: root)
        addUsjShadow(on: root)
        polishSoftTufaMossCrestMaterials(on: root)
    }

    private static func addUsjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htUsjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUsjBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softTufaMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUsjStems(on root: SCNNode) {
        if root.childNode(withName: "htUsjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUsjStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softTufaMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUsjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htUsjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUsjLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softTufaMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addUsjBees(on root: SCNNode) {
        if root.childNode(withName: "htUsjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUsjBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softTufaMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUsjDew(on root: SCNNode) {
        if root.childNode(withName: "htUsjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUsjDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softTufaMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addUsjGrass(on root: SCNNode) {
        if root.childNode(withName: "htUsjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUsjGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softTufaMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addUsjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htUsjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUsjButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softTufaMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUsjStone(on root: SCNNode) {
        if root.childNode(withName: "htUsjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUsjStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softTufaMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUsjSoil(on root: SCNNode) {
        if root.childNode(withName: "htUsjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUsjSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTufaMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUsjCloth(on root: SCNNode) {
        if root.childNode(withName: "htUsjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUsjCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTufaMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUsjBase(on root: SCNNode) {
        if root.childNode(withName: "htUsjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUsjBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTufaMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUsjShadow(on root: SCNNode) {
        if root.childNode(withName: "htUsjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUsjShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTufaMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTufaMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
