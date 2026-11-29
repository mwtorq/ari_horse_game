import SceneKit
import UIKit

/// Soft HT SoftWreathHangerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWreathHangerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJFNBlooms(on: root)
        addJFNStems(on: root)
        addJFNLeaves(on: root)
        addJFNBees(on: root)
        addJFNDew(on: root)
        addJFNGrass(on: root)
        addJFNButterfly(on: root)
        addJFNStone(on: root)
        addJFNSoil(on: root)
        addJFNCloth(on: root)
        addJFNBase(on: root)
        addJFNShadow(on: root)
        polishSoftWreathHangerMossCrestMaterials(on: root)
    }

    private static func addJFNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJFNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFNBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softWreathHangerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJFNStems(on root: SCNNode) {
        if root.childNode(withName: "htJFNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFNStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softWreathHangerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJFNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJFNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFNLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softWreathHangerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJFNBees(on root: SCNNode) {
        if root.childNode(withName: "htJFNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFNBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softWreathHangerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJFNDew(on root: SCNNode) {
        if root.childNode(withName: "htJFNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFNDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softWreathHangerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJFNGrass(on root: SCNNode) {
        if root.childNode(withName: "htJFNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFNGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softWreathHangerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJFNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJFNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFNButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softWreathHangerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJFNStone(on root: SCNNode) {
        if root.childNode(withName: "htJFNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFNStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softWreathHangerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJFNSoil(on root: SCNNode) {
        if root.childNode(withName: "htJFNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFNSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWreathHangerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJFNCloth(on root: SCNNode) {
        if root.childNode(withName: "htJFNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFNCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWreathHangerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJFNBase(on root: SCNNode) {
        if root.childNode(withName: "htJFNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFNBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWreathHangerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJFNShadow(on root: SCNNode) {
        if root.childNode(withName: "htJFNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFNShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWreathHangerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWreathHangerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
