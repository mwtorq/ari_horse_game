import SceneKit
import UIKit

/// Soft HT SoftBridleReinsMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBridleReinsMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHNUBlooms(on: root)
        addHNUStems(on: root)
        addHNULeaves(on: root)
        addHNUBees(on: root)
        addHNUDew(on: root)
        addHNUGrass(on: root)
        addHNUButterfly(on: root)
        addHNUStone(on: root)
        addHNUSoil(on: root)
        addHNUCloth(on: root)
        addHNUBase(on: root)
        addHNUShadow(on: root)
        polishSoftBridleReinsMossCrestMaterials(on: root)
    }

    private static func addHNUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHNUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNUBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBridleReinsMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHNUStems(on root: SCNNode) {
        if root.childNode(withName: "htHNUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNUStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBridleReinsMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHNULeaves(on root: SCNNode) {
        if root.childNode(withName: "htHNULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNULeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBridleReinsMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHNUBees(on root: SCNNode) {
        if root.childNode(withName: "htHNUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNUBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBridleReinsMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHNUDew(on root: SCNNode) {
        if root.childNode(withName: "htHNUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNUDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBridleReinsMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHNUGrass(on root: SCNNode) {
        if root.childNode(withName: "htHNUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNUGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBridleReinsMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHNUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHNUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNUButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBridleReinsMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHNUStone(on root: SCNNode) {
        if root.childNode(withName: "htHNUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNUStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBridleReinsMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHNUSoil(on root: SCNNode) {
        if root.childNode(withName: "htHNUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNUSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBridleReinsMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHNUCloth(on root: SCNNode) {
        if root.childNode(withName: "htHNUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNUCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBridleReinsMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHNUBase(on root: SCNNode) {
        if root.childNode(withName: "htHNUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNUBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBridleReinsMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHNUShadow(on root: SCNNode) {
        if root.childNode(withName: "htHNUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNUShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBridleReinsMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBridleReinsMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
