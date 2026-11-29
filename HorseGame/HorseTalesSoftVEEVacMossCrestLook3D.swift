import SceneKit
import UIKit

/// Soft HT SoftVEEVacMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftVEEVacMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCKUBlooms(on: root)
        addCKUStems(on: root)
        addCKULeaves(on: root)
        addCKUBees(on: root)
        addCKUDew(on: root)
        addCKUGrass(on: root)
        addCKUButterfly(on: root)
        addCKUStone(on: root)
        addCKUSoil(on: root)
        addCKUCloth(on: root)
        addCKUBase(on: root)
        addCKUShadow(on: root)
        polishSoftVEEVacMossCrestMaterials(on: root)
    }

    private static func addCKUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCKUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKUBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softVEEVacMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCKUStems(on root: SCNNode) {
        if root.childNode(withName: "htCKUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKUStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softVEEVacMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCKULeaves(on root: SCNNode) {
        if root.childNode(withName: "htCKULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKULeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softVEEVacMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCKUBees(on root: SCNNode) {
        if root.childNode(withName: "htCKUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKUBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softVEEVacMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCKUDew(on root: SCNNode) {
        if root.childNode(withName: "htCKUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKUDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softVEEVacMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCKUGrass(on root: SCNNode) {
        if root.childNode(withName: "htCKUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKUGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softVEEVacMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCKUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCKUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKUButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softVEEVacMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCKUStone(on root: SCNNode) {
        if root.childNode(withName: "htCKUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKUStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softVEEVacMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCKUSoil(on root: SCNNode) {
        if root.childNode(withName: "htCKUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKUSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softVEEVacMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCKUCloth(on root: SCNNode) {
        if root.childNode(withName: "htCKUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKUCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softVEEVacMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCKUBase(on root: SCNNode) {
        if root.childNode(withName: "htCKUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKUBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softVEEVacMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCKUShadow(on root: SCNNode) {
        if root.childNode(withName: "htCKUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKUShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softVEEVacMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftVEEVacMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
