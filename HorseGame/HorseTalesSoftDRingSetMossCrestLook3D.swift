import SceneKit
import UIKit

/// Soft HT SoftDRingSetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDRingSetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCOUBlooms(on: root)
        addCOUStems(on: root)
        addCOULeaves(on: root)
        addCOUBees(on: root)
        addCOUDew(on: root)
        addCOUGrass(on: root)
        addCOUButterfly(on: root)
        addCOUStone(on: root)
        addCOUSoil(on: root)
        addCOUCloth(on: root)
        addCOUBase(on: root)
        addCOUShadow(on: root)
        polishSoftDRingSetMossCrestMaterials(on: root)
    }

    private static func addCOUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCOUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOUBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softDRingSetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCOUStems(on root: SCNNode) {
        if root.childNode(withName: "htCOUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOUStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softDRingSetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCOULeaves(on root: SCNNode) {
        if root.childNode(withName: "htCOULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOULeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softDRingSetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCOUBees(on root: SCNNode) {
        if root.childNode(withName: "htCOUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOUBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softDRingSetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCOUDew(on root: SCNNode) {
        if root.childNode(withName: "htCOUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOUDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softDRingSetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCOUGrass(on root: SCNNode) {
        if root.childNode(withName: "htCOUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOUGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softDRingSetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCOUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCOUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOUButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softDRingSetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCOUStone(on root: SCNNode) {
        if root.childNode(withName: "htCOUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOUStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softDRingSetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCOUSoil(on root: SCNNode) {
        if root.childNode(withName: "htCOUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOUSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDRingSetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCOUCloth(on root: SCNNode) {
        if root.childNode(withName: "htCOUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOUCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDRingSetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCOUBase(on root: SCNNode) {
        if root.childNode(withName: "htCOUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOUBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDRingSetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCOUShadow(on root: SCNNode) {
        if root.childNode(withName: "htCOUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOUShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDRingSetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDRingSetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
