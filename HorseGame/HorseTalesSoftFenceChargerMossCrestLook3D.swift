import SceneKit
import UIKit

/// Soft HT SoftFenceChargerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFenceChargerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGVOBlooms(on: root)
        addGVOStems(on: root)
        addGVOLeaves(on: root)
        addGVOBees(on: root)
        addGVODew(on: root)
        addGVOGrass(on: root)
        addGVOButterfly(on: root)
        addGVOStone(on: root)
        addGVOSoil(on: root)
        addGVOCloth(on: root)
        addGVOBase(on: root)
        addGVOShadow(on: root)
        polishSoftFenceChargerMossCrestMaterials(on: root)
    }

    private static func addGVOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGVOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVOBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softFenceChargerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGVOStems(on root: SCNNode) {
        if root.childNode(withName: "htGVOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVOStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softFenceChargerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGVOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGVOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVOLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softFenceChargerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGVOBees(on root: SCNNode) {
        if root.childNode(withName: "htGVOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVOBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softFenceChargerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGVODew(on root: SCNNode) {
        if root.childNode(withName: "htGVODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVODew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softFenceChargerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGVOGrass(on root: SCNNode) {
        if root.childNode(withName: "htGVOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVOGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softFenceChargerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGVOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGVOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVOButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softFenceChargerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGVOStone(on root: SCNNode) {
        if root.childNode(withName: "htGVOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVOStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softFenceChargerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGVOSoil(on root: SCNNode) {
        if root.childNode(withName: "htGVOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVOSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFenceChargerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGVOCloth(on root: SCNNode) {
        if root.childNode(withName: "htGVOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVOCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFenceChargerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGVOBase(on root: SCNNode) {
        if root.childNode(withName: "htGVOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVOBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFenceChargerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGVOShadow(on root: SCNNode) {
        if root.childNode(withName: "htGVOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVOShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFenceChargerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFenceChargerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
