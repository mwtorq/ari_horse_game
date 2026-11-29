import SceneKit
import UIKit

/// Soft HT SoftSteppingStoneMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSteppingStoneMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAswBlooms(on: root)
        addAswStems(on: root)
        addAswLeaves(on: root)
        addAswBees(on: root)
        addAswDew(on: root)
        addAswGrass(on: root)
        addAswButterfly(on: root)
        addAswStone(on: root)
        addAswSoil(on: root)
        addAswCloth(on: root)
        addAswBase(on: root)
        addAswShadow(on: root)
        polishSoftSteppingStoneMossCrestMaterials(on: root)
    }

    private static func addAswBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAswBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAswBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSteppingStoneMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAswStems(on root: SCNNode) {
        if root.childNode(withName: "htAswStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAswStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSteppingStoneMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAswLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAswLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAswLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSteppingStoneMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAswBees(on root: SCNNode) {
        if root.childNode(withName: "htAswBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAswBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSteppingStoneMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAswDew(on root: SCNNode) {
        if root.childNode(withName: "htAswDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAswDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSteppingStoneMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAswGrass(on root: SCNNode) {
        if root.childNode(withName: "htAswGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAswGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSteppingStoneMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAswButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAswButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAswButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSteppingStoneMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAswStone(on root: SCNNode) {
        if root.childNode(withName: "htAswStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAswStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSteppingStoneMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAswSoil(on root: SCNNode) {
        if root.childNode(withName: "htAswSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAswSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSteppingStoneMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAswCloth(on root: SCNNode) {
        if root.childNode(withName: "htAswCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAswCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSteppingStoneMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAswBase(on root: SCNNode) {
        if root.childNode(withName: "htAswBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAswBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSteppingStoneMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAswShadow(on root: SCNNode) {
        if root.childNode(withName: "htAswShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAswShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSteppingStoneMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSteppingStoneMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
