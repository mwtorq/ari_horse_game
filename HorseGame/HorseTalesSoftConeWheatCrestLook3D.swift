import SceneKit
import UIKit

/// Soft HT SoftConeWheatCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftConeWheatCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addOkkBlooms(on: root)
        addOkkStems(on: root)
        addOkkLeaves(on: root)
        addOkkBees(on: root)
        addOkkDew(on: root)
        addOkkGrass(on: root)
        addOkkButterfly(on: root)
        addOkkStone(on: root)
        addOkkSoil(on: root)
        addOkkCloth(on: root)
        addOkkBase(on: root)
        addOkkShadow(on: root)
        polishSoftConeWheatCrestMaterials(on: root)
    }

    private static func addOkkBlooms(on root: SCNNode) {
        if root.childNode(withName: "htOkkBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOkkBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softConeWheatCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOkkStems(on root: SCNNode) {
        if root.childNode(withName: "htOkkStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOkkStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softConeWheatCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOkkLeaves(on root: SCNNode) {
        if root.childNode(withName: "htOkkLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOkkLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softConeWheatCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addOkkBees(on root: SCNNode) {
        if root.childNode(withName: "htOkkBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOkkBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softConeWheatCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOkkDew(on root: SCNNode) {
        if root.childNode(withName: "htOkkDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOkkDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softConeWheatCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addOkkGrass(on root: SCNNode) {
        if root.childNode(withName: "htOkkGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOkkGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softConeWheatCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addOkkButterfly(on root: SCNNode) {
        if root.childNode(withName: "htOkkButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOkkButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softConeWheatCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOkkStone(on root: SCNNode) {
        if root.childNode(withName: "htOkkStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOkkStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softConeWheatCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOkkSoil(on root: SCNNode) {
        if root.childNode(withName: "htOkkSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOkkSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softConeWheatCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOkkCloth(on root: SCNNode) {
        if root.childNode(withName: "htOkkCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOkkCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softConeWheatCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOkkBase(on root: SCNNode) {
        if root.childNode(withName: "htOkkBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOkkBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softConeWheatCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOkkShadow(on root: SCNNode) {
        if root.childNode(withName: "htOkkShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOkkShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softConeWheatCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftConeWheatCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
