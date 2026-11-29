import SceneKit
import UIKit

/// Soft HT SoftStepMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStepMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addXnwBlooms(on: root)
        addXnwStems(on: root)
        addXnwLeaves(on: root)
        addXnwBees(on: root)
        addXnwDew(on: root)
        addXnwGrass(on: root)
        addXnwButterfly(on: root)
        addXnwStone(on: root)
        addXnwSoil(on: root)
        addXnwCloth(on: root)
        addXnwBase(on: root)
        addXnwShadow(on: root)
        polishSoftStepMossCrestMaterials(on: root)
    }

    private static func addXnwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htXnwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXnwBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softStepMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXnwStems(on root: SCNNode) {
        if root.childNode(withName: "htXnwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXnwStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softStepMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXnwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htXnwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXnwLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softStepMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addXnwBees(on root: SCNNode) {
        if root.childNode(withName: "htXnwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXnwBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softStepMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXnwDew(on root: SCNNode) {
        if root.childNode(withName: "htXnwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXnwDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softStepMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addXnwGrass(on root: SCNNode) {
        if root.childNode(withName: "htXnwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXnwGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softStepMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addXnwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htXnwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXnwButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softStepMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXnwStone(on root: SCNNode) {
        if root.childNode(withName: "htXnwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXnwStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softStepMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXnwSoil(on root: SCNNode) {
        if root.childNode(withName: "htXnwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXnwSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStepMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXnwCloth(on root: SCNNode) {
        if root.childNode(withName: "htXnwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXnwCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStepMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXnwBase(on root: SCNNode) {
        if root.childNode(withName: "htXnwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXnwBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStepMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXnwShadow(on root: SCNNode) {
        if root.childNode(withName: "htXnwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXnwShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStepMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStepMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
