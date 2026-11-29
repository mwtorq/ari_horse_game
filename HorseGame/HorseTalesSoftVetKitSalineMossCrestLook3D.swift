import SceneKit
import UIKit

/// Soft HT SoftVetKitSalineMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftVetKitSalineMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHLUBlooms(on: root)
        addHLUStems(on: root)
        addHLULeaves(on: root)
        addHLUBees(on: root)
        addHLUDew(on: root)
        addHLUGrass(on: root)
        addHLUButterfly(on: root)
        addHLUStone(on: root)
        addHLUSoil(on: root)
        addHLUCloth(on: root)
        addHLUBase(on: root)
        addHLUShadow(on: root)
        polishSoftVetKitSalineMossCrestMaterials(on: root)
    }

    private static func addHLUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHLUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLUBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softVetKitSalineMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHLUStems(on root: SCNNode) {
        if root.childNode(withName: "htHLUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLUStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softVetKitSalineMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHLULeaves(on root: SCNNode) {
        if root.childNode(withName: "htHLULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLULeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softVetKitSalineMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHLUBees(on root: SCNNode) {
        if root.childNode(withName: "htHLUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLUBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softVetKitSalineMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHLUDew(on root: SCNNode) {
        if root.childNode(withName: "htHLUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLUDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softVetKitSalineMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHLUGrass(on root: SCNNode) {
        if root.childNode(withName: "htHLUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLUGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softVetKitSalineMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHLUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHLUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLUButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softVetKitSalineMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHLUStone(on root: SCNNode) {
        if root.childNode(withName: "htHLUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLUStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softVetKitSalineMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHLUSoil(on root: SCNNode) {
        if root.childNode(withName: "htHLUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLUSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softVetKitSalineMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHLUCloth(on root: SCNNode) {
        if root.childNode(withName: "htHLUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLUCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softVetKitSalineMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHLUBase(on root: SCNNode) {
        if root.childNode(withName: "htHLUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLUBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softVetKitSalineMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHLUShadow(on root: SCNNode) {
        if root.childNode(withName: "htHLUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLUShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softVetKitSalineMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftVetKitSalineMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
