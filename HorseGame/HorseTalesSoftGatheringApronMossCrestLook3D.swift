import SceneKit
import UIKit

/// Soft HT SoftGatheringApronMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGatheringApronMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDPUBlooms(on: root)
        addDPUStems(on: root)
        addDPULeaves(on: root)
        addDPUBees(on: root)
        addDPUDew(on: root)
        addDPUGrass(on: root)
        addDPUButterfly(on: root)
        addDPUStone(on: root)
        addDPUSoil(on: root)
        addDPUCloth(on: root)
        addDPUBase(on: root)
        addDPUShadow(on: root)
        polishSoftGatheringApronMossCrestMaterials(on: root)
    }

    private static func addDPUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDPUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPUBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softGatheringApronMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDPUStems(on root: SCNNode) {
        if root.childNode(withName: "htDPUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPUStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softGatheringApronMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDPULeaves(on root: SCNNode) {
        if root.childNode(withName: "htDPULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPULeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softGatheringApronMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDPUBees(on root: SCNNode) {
        if root.childNode(withName: "htDPUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPUBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softGatheringApronMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDPUDew(on root: SCNNode) {
        if root.childNode(withName: "htDPUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPUDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softGatheringApronMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDPUGrass(on root: SCNNode) {
        if root.childNode(withName: "htDPUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPUGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softGatheringApronMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDPUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDPUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPUButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softGatheringApronMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDPUStone(on root: SCNNode) {
        if root.childNode(withName: "htDPUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPUStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softGatheringApronMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDPUSoil(on root: SCNNode) {
        if root.childNode(withName: "htDPUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPUSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGatheringApronMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDPUCloth(on root: SCNNode) {
        if root.childNode(withName: "htDPUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPUCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGatheringApronMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDPUBase(on root: SCNNode) {
        if root.childNode(withName: "htDPUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPUBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGatheringApronMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDPUShadow(on root: SCNNode) {
        if root.childNode(withName: "htDPUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPUShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGatheringApronMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGatheringApronMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
