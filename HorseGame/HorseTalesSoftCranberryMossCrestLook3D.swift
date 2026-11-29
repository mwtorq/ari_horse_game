import SceneKit
import UIKit

/// Soft HT SoftCranberryMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCranberryMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLowBlooms(on: root)
        addLowStems(on: root)
        addLowLeaves(on: root)
        addLowBees(on: root)
        addLowDew(on: root)
        addLowGrass(on: root)
        addLowButterfly(on: root)
        addLowStone(on: root)
        addLowSoil(on: root)
        addLowCloth(on: root)
        addLowBase(on: root)
        addLowShadow(on: root)
        polishSoftCranberryMossCrestMaterials(on: root)
    }

    private static func addLowBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLowBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLowBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCranberryMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLowStems(on root: SCNNode) {
        if root.childNode(withName: "htLowStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLowStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCranberryMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLowLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLowLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLowLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCranberryMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLowBees(on root: SCNNode) {
        if root.childNode(withName: "htLowBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLowBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCranberryMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLowDew(on root: SCNNode) {
        if root.childNode(withName: "htLowDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLowDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCranberryMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLowGrass(on root: SCNNode) {
        if root.childNode(withName: "htLowGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLowGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCranberryMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLowButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLowButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLowButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCranberryMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLowStone(on root: SCNNode) {
        if root.childNode(withName: "htLowStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLowStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCranberryMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLowSoil(on root: SCNNode) {
        if root.childNode(withName: "htLowSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLowSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCranberryMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLowCloth(on root: SCNNode) {
        if root.childNode(withName: "htLowCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLowCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCranberryMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLowBase(on root: SCNNode) {
        if root.childNode(withName: "htLowBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLowBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCranberryMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLowShadow(on root: SCNNode) {
        if root.childNode(withName: "htLowShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLowShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCranberryMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCranberryMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
