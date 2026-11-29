import SceneKit
import UIKit

/// Soft HT SoftWarmupRingBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWarmupRingBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGJUBlooms(on: root)
        addGJUStems(on: root)
        addGJULeaves(on: root)
        addGJUBees(on: root)
        addGJUDew(on: root)
        addGJUGrass(on: root)
        addGJUButterfly(on: root)
        addGJUStone(on: root)
        addGJUSoil(on: root)
        addGJUCloth(on: root)
        addGJUBase(on: root)
        addGJUShadow(on: root)
        polishSoftWarmupRingBarnMossCrestMaterials(on: root)
    }

    private static func addGJUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGJUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJUBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softWarmupRingBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGJUStems(on root: SCNNode) {
        if root.childNode(withName: "htGJUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJUStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softWarmupRingBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGJULeaves(on root: SCNNode) {
        if root.childNode(withName: "htGJULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJULeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softWarmupRingBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGJUBees(on root: SCNNode) {
        if root.childNode(withName: "htGJUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJUBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softWarmupRingBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGJUDew(on root: SCNNode) {
        if root.childNode(withName: "htGJUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJUDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softWarmupRingBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGJUGrass(on root: SCNNode) {
        if root.childNode(withName: "htGJUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJUGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softWarmupRingBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGJUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGJUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJUButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softWarmupRingBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGJUStone(on root: SCNNode) {
        if root.childNode(withName: "htGJUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJUStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softWarmupRingBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGJUSoil(on root: SCNNode) {
        if root.childNode(withName: "htGJUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJUSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWarmupRingBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGJUCloth(on root: SCNNode) {
        if root.childNode(withName: "htGJUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJUCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWarmupRingBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGJUBase(on root: SCNNode) {
        if root.childNode(withName: "htGJUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJUBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWarmupRingBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGJUShadow(on root: SCNNode) {
        if root.childNode(withName: "htGJUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJUShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWarmupRingBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWarmupRingBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
