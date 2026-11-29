import SceneKit
import UIKit

/// Soft HT SoftWreathMountBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWreathMountBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJFUBlooms(on: root)
        addJFUStems(on: root)
        addJFULeaves(on: root)
        addJFUBees(on: root)
        addJFUDew(on: root)
        addJFUGrass(on: root)
        addJFUButterfly(on: root)
        addJFUStone(on: root)
        addJFUSoil(on: root)
        addJFUCloth(on: root)
        addJFUBase(on: root)
        addJFUShadow(on: root)
        polishSoftWreathMountBarnMossCrestMaterials(on: root)
    }

    private static func addJFUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJFUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFUBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softWreathMountBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJFUStems(on root: SCNNode) {
        if root.childNode(withName: "htJFUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFUStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softWreathMountBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJFULeaves(on root: SCNNode) {
        if root.childNode(withName: "htJFULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFULeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softWreathMountBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJFUBees(on root: SCNNode) {
        if root.childNode(withName: "htJFUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFUBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softWreathMountBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJFUDew(on root: SCNNode) {
        if root.childNode(withName: "htJFUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFUDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softWreathMountBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJFUGrass(on root: SCNNode) {
        if root.childNode(withName: "htJFUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFUGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softWreathMountBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJFUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJFUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFUButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softWreathMountBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJFUStone(on root: SCNNode) {
        if root.childNode(withName: "htJFUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFUStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softWreathMountBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJFUSoil(on root: SCNNode) {
        if root.childNode(withName: "htJFUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFUSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWreathMountBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJFUCloth(on root: SCNNode) {
        if root.childNode(withName: "htJFUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFUCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWreathMountBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJFUBase(on root: SCNNode) {
        if root.childNode(withName: "htJFUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFUBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWreathMountBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJFUShadow(on root: SCNNode) {
        if root.childNode(withName: "htJFUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFUShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWreathMountBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWreathMountBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
