import SceneKit
import UIKit

/// Soft HT SoftAnemoneMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAnemoneMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addVelBlooms(on: root)
        addVelStems(on: root)
        addVelLeaves(on: root)
        addVelBees(on: root)
        addVelDew(on: root)
        addVelGrass(on: root)
        addVelButterfly(on: root)
        addVelStone(on: root)
        addVelSoil(on: root)
        addVelCloth(on: root)
        addVelBase(on: root)
        addVelShadow(on: root)
        polishSoftAnemoneMossCrestMaterials(on: root)
    }

    private static func addVelBlooms(on root: SCNNode) {
        if root.childNode(withName: "htVelBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVelBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softAnemoneMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVelStems(on root: SCNNode) {
        if root.childNode(withName: "htVelStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVelStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softAnemoneMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVelLeaves(on root: SCNNode) {
        if root.childNode(withName: "htVelLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVelLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softAnemoneMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addVelBees(on root: SCNNode) {
        if root.childNode(withName: "htVelBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVelBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softAnemoneMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVelDew(on root: SCNNode) {
        if root.childNode(withName: "htVelDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVelDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softAnemoneMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addVelGrass(on root: SCNNode) {
        if root.childNode(withName: "htVelGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVelGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softAnemoneMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addVelButterfly(on root: SCNNode) {
        if root.childNode(withName: "htVelButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVelButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softAnemoneMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVelStone(on root: SCNNode) {
        if root.childNode(withName: "htVelStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVelStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softAnemoneMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVelSoil(on root: SCNNode) {
        if root.childNode(withName: "htVelSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVelSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAnemoneMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVelCloth(on root: SCNNode) {
        if root.childNode(withName: "htVelCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVelCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAnemoneMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVelBase(on root: SCNNode) {
        if root.childNode(withName: "htVelBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVelBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAnemoneMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVelShadow(on root: SCNNode) {
        if root.childNode(withName: "htVelShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVelShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAnemoneMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAnemoneMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
