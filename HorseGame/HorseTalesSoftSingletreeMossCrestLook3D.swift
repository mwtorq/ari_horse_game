import SceneKit
import UIKit

/// Soft HT SoftSingletreeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSingletreeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBWCBlooms(on: root)
        addBWCStems(on: root)
        addBWCLeaves(on: root)
        addBWCBees(on: root)
        addBWCDew(on: root)
        addBWCGrass(on: root)
        addBWCButterfly(on: root)
        addBWCStone(on: root)
        addBWCSoil(on: root)
        addBWCCloth(on: root)
        addBWCBase(on: root)
        addBWCShadow(on: root)
        polishSoftSingletreeMossCrestMaterials(on: root)
    }

    private static func addBWCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBWCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWCBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softSingletreeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBWCStems(on root: SCNNode) {
        if root.childNode(withName: "htBWCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWCStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softSingletreeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBWCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBWCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWCLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softSingletreeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBWCBees(on root: SCNNode) {
        if root.childNode(withName: "htBWCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWCBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softSingletreeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBWCDew(on root: SCNNode) {
        if root.childNode(withName: "htBWCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWCDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softSingletreeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBWCGrass(on root: SCNNode) {
        if root.childNode(withName: "htBWCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWCGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softSingletreeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBWCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBWCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWCButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softSingletreeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBWCStone(on root: SCNNode) {
        if root.childNode(withName: "htBWCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWCStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softSingletreeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBWCSoil(on root: SCNNode) {
        if root.childNode(withName: "htBWCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWCSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSingletreeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBWCCloth(on root: SCNNode) {
        if root.childNode(withName: "htBWCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWCCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSingletreeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBWCBase(on root: SCNNode) {
        if root.childNode(withName: "htBWCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWCBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSingletreeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBWCShadow(on root: SCNNode) {
        if root.childNode(withName: "htBWCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWCShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSingletreeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSingletreeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
