import SceneKit
import UIKit

/// Soft HT SoftHorseshoeCrabMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHorseshoeCrabMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGekBlooms(on: root)
        addGekStems(on: root)
        addGekLeaves(on: root)
        addGekBees(on: root)
        addGekDew(on: root)
        addGekGrass(on: root)
        addGekButterfly(on: root)
        addGekStone(on: root)
        addGekSoil(on: root)
        addGekCloth(on: root)
        addGekBase(on: root)
        addGekShadow(on: root)
        polishSoftHorseshoeCrabMossCrestMaterials(on: root)
    }

    private static func addGekBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGekBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGekBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softHorseshoeCrabMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGekStems(on root: SCNNode) {
        if root.childNode(withName: "htGekStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGekStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softHorseshoeCrabMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGekLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGekLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGekLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softHorseshoeCrabMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGekBees(on root: SCNNode) {
        if root.childNode(withName: "htGekBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGekBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softHorseshoeCrabMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGekDew(on root: SCNNode) {
        if root.childNode(withName: "htGekDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGekDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softHorseshoeCrabMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGekGrass(on root: SCNNode) {
        if root.childNode(withName: "htGekGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGekGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softHorseshoeCrabMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGekButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGekButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGekButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softHorseshoeCrabMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGekStone(on root: SCNNode) {
        if root.childNode(withName: "htGekStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGekStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softHorseshoeCrabMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGekSoil(on root: SCNNode) {
        if root.childNode(withName: "htGekSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGekSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHorseshoeCrabMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGekCloth(on root: SCNNode) {
        if root.childNode(withName: "htGekCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGekCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHorseshoeCrabMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGekBase(on root: SCNNode) {
        if root.childNode(withName: "htGekBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGekBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHorseshoeCrabMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGekShadow(on root: SCNNode) {
        if root.childNode(withName: "htGekShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGekShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHorseshoeCrabMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHorseshoeCrabMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
