import SceneKit
import UIKit

/// Soft HT SoftLemonBalmCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLemonBalmCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLmcBlooms(on: root)
        addLmcStems(on: root)
        addLmcLeaves(on: root)
        addLmcBees(on: root)
        addLmcDew(on: root)
        addLmcGrass(on: root)
        addLmcButterfly(on: root)
        addLmcStone(on: root)
        addLmcSoil(on: root)
        addLmcCloth(on: root)
        addLmcBase(on: root)
        addLmcShadow(on: root)
        polishSoftLemonBalmCrestMaterials(on: root)
    }

    private static func addLmcBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLmcBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmcBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softLemonBalmCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLmcStems(on root: SCNNode) {
        if root.childNode(withName: "htLmcStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmcStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softLemonBalmCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLmcLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLmcLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmcLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softLemonBalmCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLmcBees(on root: SCNNode) {
        if root.childNode(withName: "htLmcBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmcBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softLemonBalmCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLmcDew(on root: SCNNode) {
        if root.childNode(withName: "htLmcDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmcDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softLemonBalmCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLmcGrass(on root: SCNNode) {
        if root.childNode(withName: "htLmcGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmcGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softLemonBalmCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLmcButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLmcButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmcButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softLemonBalmCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLmcStone(on root: SCNNode) {
        if root.childNode(withName: "htLmcStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmcStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softLemonBalmCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLmcSoil(on root: SCNNode) {
        if root.childNode(withName: "htLmcSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmcSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLemonBalmCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLmcCloth(on root: SCNNode) {
        if root.childNode(withName: "htLmcCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmcCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLemonBalmCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLmcBase(on root: SCNNode) {
        if root.childNode(withName: "htLmcBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmcBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLemonBalmCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLmcShadow(on root: SCNNode) {
        if root.childNode(withName: "htLmcShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmcShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLemonBalmCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLemonBalmCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
