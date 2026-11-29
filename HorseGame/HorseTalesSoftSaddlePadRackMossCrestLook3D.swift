import SceneKit
import UIKit

/// Soft HT SoftSaddlePadRackMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSaddlePadRackMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLmkBlooms(on: root)
        addLmkStems(on: root)
        addLmkLeaves(on: root)
        addLmkBees(on: root)
        addLmkDew(on: root)
        addLmkGrass(on: root)
        addLmkButterfly(on: root)
        addLmkStone(on: root)
        addLmkSoil(on: root)
        addLmkCloth(on: root)
        addLmkBase(on: root)
        addLmkShadow(on: root)
        polishSoftSaddlePadRackMossCrestMaterials(on: root)
    }

    private static func addLmkBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLmkBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmkBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softSaddlePadRackMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLmkStems(on root: SCNNode) {
        if root.childNode(withName: "htLmkStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmkStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softSaddlePadRackMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLmkLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLmkLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmkLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softSaddlePadRackMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLmkBees(on root: SCNNode) {
        if root.childNode(withName: "htLmkBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmkBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softSaddlePadRackMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLmkDew(on root: SCNNode) {
        if root.childNode(withName: "htLmkDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmkDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softSaddlePadRackMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLmkGrass(on root: SCNNode) {
        if root.childNode(withName: "htLmkGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmkGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softSaddlePadRackMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLmkButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLmkButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmkButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softSaddlePadRackMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLmkStone(on root: SCNNode) {
        if root.childNode(withName: "htLmkStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmkStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softSaddlePadRackMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLmkSoil(on root: SCNNode) {
        if root.childNode(withName: "htLmkSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmkSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSaddlePadRackMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLmkCloth(on root: SCNNode) {
        if root.childNode(withName: "htLmkCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmkCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSaddlePadRackMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLmkBase(on root: SCNNode) {
        if root.childNode(withName: "htLmkBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmkBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSaddlePadRackMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLmkShadow(on root: SCNNode) {
        if root.childNode(withName: "htLmkShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmkShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSaddlePadRackMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSaddlePadRackMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
