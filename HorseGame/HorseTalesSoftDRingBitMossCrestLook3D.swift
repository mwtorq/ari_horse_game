import SceneKit
import UIKit

/// Soft HT SoftDRingBitMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDRingBitMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAWUBlooms(on: root)
        addAWUStems(on: root)
        addAWULeaves(on: root)
        addAWUBees(on: root)
        addAWUDew(on: root)
        addAWUGrass(on: root)
        addAWUButterfly(on: root)
        addAWUStone(on: root)
        addAWUSoil(on: root)
        addAWUCloth(on: root)
        addAWUBase(on: root)
        addAWUShadow(on: root)
        polishSoftDRingBitMossCrestMaterials(on: root)
    }

    private static func addAWUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAWUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWUBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softDRingBitMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAWUStems(on root: SCNNode) {
        if root.childNode(withName: "htAWUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWUStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softDRingBitMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAWULeaves(on root: SCNNode) {
        if root.childNode(withName: "htAWULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWULeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softDRingBitMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAWUBees(on root: SCNNode) {
        if root.childNode(withName: "htAWUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWUBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softDRingBitMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAWUDew(on root: SCNNode) {
        if root.childNode(withName: "htAWUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWUDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softDRingBitMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAWUGrass(on root: SCNNode) {
        if root.childNode(withName: "htAWUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWUGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softDRingBitMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAWUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAWUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWUButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softDRingBitMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAWUStone(on root: SCNNode) {
        if root.childNode(withName: "htAWUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWUStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softDRingBitMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAWUSoil(on root: SCNNode) {
        if root.childNode(withName: "htAWUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWUSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDRingBitMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAWUCloth(on root: SCNNode) {
        if root.childNode(withName: "htAWUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWUCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDRingBitMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAWUBase(on root: SCNNode) {
        if root.childNode(withName: "htAWUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWUBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDRingBitMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAWUShadow(on root: SCNNode) {
        if root.childNode(withName: "htAWUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWUShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDRingBitMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDRingBitMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
