import SceneKit
import UIKit

/// Soft HT SoftLidMountBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLidMountBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKASBlooms(on: root)
        addKASStems(on: root)
        addKASLeaves(on: root)
        addKASBees(on: root)
        addKASDew(on: root)
        addKASGrass(on: root)
        addKASButterfly(on: root)
        addKASStone(on: root)
        addKASSoil(on: root)
        addKASCloth(on: root)
        addKASBase(on: root)
        addKASShadow(on: root)
        polishSoftLidMountBarnMossCrestMaterials(on: root)
    }

    private static func addKASBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKASBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKASBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softLidMountBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKASStems(on root: SCNNode) {
        if root.childNode(withName: "htKASStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKASStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softLidMountBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKASLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKASLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKASLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softLidMountBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKASBees(on root: SCNNode) {
        if root.childNode(withName: "htKASBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKASBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softLidMountBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKASDew(on root: SCNNode) {
        if root.childNode(withName: "htKASDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKASDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softLidMountBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKASGrass(on root: SCNNode) {
        if root.childNode(withName: "htKASGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKASGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softLidMountBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKASButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKASButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKASButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softLidMountBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKASStone(on root: SCNNode) {
        if root.childNode(withName: "htKASStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKASStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softLidMountBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKASSoil(on root: SCNNode) {
        if root.childNode(withName: "htKASSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKASSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLidMountBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKASCloth(on root: SCNNode) {
        if root.childNode(withName: "htKASCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKASCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLidMountBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKASBase(on root: SCNNode) {
        if root.childNode(withName: "htKASBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKASBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLidMountBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKASShadow(on root: SCNNode) {
        if root.childNode(withName: "htKASShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKASShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLidMountBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLidMountBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
