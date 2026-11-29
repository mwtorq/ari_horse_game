import SceneKit
import UIKit

/// Soft HT SoftSaddleStringMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSaddleStringMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBUWBlooms(on: root)
        addBUWStems(on: root)
        addBUWLeaves(on: root)
        addBUWBees(on: root)
        addBUWDew(on: root)
        addBUWGrass(on: root)
        addBUWButterfly(on: root)
        addBUWStone(on: root)
        addBUWSoil(on: root)
        addBUWCloth(on: root)
        addBUWBase(on: root)
        addBUWShadow(on: root)
        polishSoftSaddleStringMossCrestMaterials(on: root)
    }

    private static func addBUWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBUWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUWBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softSaddleStringMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBUWStems(on root: SCNNode) {
        if root.childNode(withName: "htBUWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUWStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softSaddleStringMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBUWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBUWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUWLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softSaddleStringMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBUWBees(on root: SCNNode) {
        if root.childNode(withName: "htBUWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUWBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softSaddleStringMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBUWDew(on root: SCNNode) {
        if root.childNode(withName: "htBUWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUWDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softSaddleStringMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBUWGrass(on root: SCNNode) {
        if root.childNode(withName: "htBUWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUWGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softSaddleStringMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBUWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBUWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUWButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softSaddleStringMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBUWStone(on root: SCNNode) {
        if root.childNode(withName: "htBUWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUWStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softSaddleStringMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBUWSoil(on root: SCNNode) {
        if root.childNode(withName: "htBUWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUWSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSaddleStringMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBUWCloth(on root: SCNNode) {
        if root.childNode(withName: "htBUWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUWCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSaddleStringMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBUWBase(on root: SCNNode) {
        if root.childNode(withName: "htBUWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUWBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSaddleStringMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBUWShadow(on root: SCNNode) {
        if root.childNode(withName: "htBUWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUWShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSaddleStringMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSaddleStringMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
