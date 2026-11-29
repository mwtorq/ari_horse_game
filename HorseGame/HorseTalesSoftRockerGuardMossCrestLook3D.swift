import SceneKit
import UIKit

/// Soft HT SoftRockerGuardMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRockerGuardMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEQNBlooms(on: root)
        addEQNStems(on: root)
        addEQNLeaves(on: root)
        addEQNBees(on: root)
        addEQNDew(on: root)
        addEQNGrass(on: root)
        addEQNButterfly(on: root)
        addEQNStone(on: root)
        addEQNSoil(on: root)
        addEQNCloth(on: root)
        addEQNBase(on: root)
        addEQNShadow(on: root)
        polishSoftRockerGuardMossCrestMaterials(on: root)
    }

    private static func addEQNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEQNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQNBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softRockerGuardMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEQNStems(on root: SCNNode) {
        if root.childNode(withName: "htEQNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQNStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softRockerGuardMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEQNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEQNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQNLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softRockerGuardMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEQNBees(on root: SCNNode) {
        if root.childNode(withName: "htEQNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQNBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softRockerGuardMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEQNDew(on root: SCNNode) {
        if root.childNode(withName: "htEQNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQNDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softRockerGuardMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEQNGrass(on root: SCNNode) {
        if root.childNode(withName: "htEQNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQNGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softRockerGuardMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEQNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEQNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQNButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softRockerGuardMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEQNStone(on root: SCNNode) {
        if root.childNode(withName: "htEQNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQNStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softRockerGuardMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEQNSoil(on root: SCNNode) {
        if root.childNode(withName: "htEQNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQNSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRockerGuardMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEQNCloth(on root: SCNNode) {
        if root.childNode(withName: "htEQNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQNCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRockerGuardMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEQNBase(on root: SCNNode) {
        if root.childNode(withName: "htEQNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQNBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRockerGuardMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEQNShadow(on root: SCNNode) {
        if root.childNode(withName: "htEQNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQNShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRockerGuardMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRockerGuardMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
