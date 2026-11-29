import SceneKit
import UIKit

/// Soft HT SoftUrartuWheatCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftUrartuWheatCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addVkkBlooms(on: root)
        addVkkStems(on: root)
        addVkkLeaves(on: root)
        addVkkBees(on: root)
        addVkkDew(on: root)
        addVkkGrass(on: root)
        addVkkButterfly(on: root)
        addVkkStone(on: root)
        addVkkSoil(on: root)
        addVkkCloth(on: root)
        addVkkBase(on: root)
        addVkkShadow(on: root)
        polishSoftUrartuWheatCrestMaterials(on: root)
    }

    private static func addVkkBlooms(on root: SCNNode) {
        if root.childNode(withName: "htVkkBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVkkBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softUrartuWheatCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVkkStems(on root: SCNNode) {
        if root.childNode(withName: "htVkkStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVkkStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softUrartuWheatCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVkkLeaves(on root: SCNNode) {
        if root.childNode(withName: "htVkkLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVkkLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softUrartuWheatCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addVkkBees(on root: SCNNode) {
        if root.childNode(withName: "htVkkBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVkkBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softUrartuWheatCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVkkDew(on root: SCNNode) {
        if root.childNode(withName: "htVkkDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVkkDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softUrartuWheatCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addVkkGrass(on root: SCNNode) {
        if root.childNode(withName: "htVkkGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVkkGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softUrartuWheatCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addVkkButterfly(on root: SCNNode) {
        if root.childNode(withName: "htVkkButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVkkButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softUrartuWheatCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVkkStone(on root: SCNNode) {
        if root.childNode(withName: "htVkkStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVkkStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softUrartuWheatCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVkkSoil(on root: SCNNode) {
        if root.childNode(withName: "htVkkSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVkkSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softUrartuWheatCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVkkCloth(on root: SCNNode) {
        if root.childNode(withName: "htVkkCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVkkCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softUrartuWheatCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVkkBase(on root: SCNNode) {
        if root.childNode(withName: "htVkkBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVkkBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softUrartuWheatCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVkkShadow(on root: SCNNode) {
        if root.childNode(withName: "htVkkShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVkkShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softUrartuWheatCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftUrartuWheatCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
