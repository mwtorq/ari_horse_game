import SceneKit
import UIKit

/// Soft HT SoftNoBowWrapBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNoBowWrapBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGAABlooms(on: root)
        addGAAStems(on: root)
        addGAALeaves(on: root)
        addGAABees(on: root)
        addGAADew(on: root)
        addGAAGrass(on: root)
        addGAAButterfly(on: root)
        addGAAStone(on: root)
        addGAASoil(on: root)
        addGAACloth(on: root)
        addGAABase(on: root)
        addGAAShadow(on: root)
        polishSoftNoBowWrapBarnMossCrestMaterials(on: root)
    }

    private static func addGAABlooms(on root: SCNNode) {
        if root.childNode(withName: "htGAABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAABlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softNoBowWrapBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGAAStems(on root: SCNNode) {
        if root.childNode(withName: "htGAAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAAStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softNoBowWrapBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGAALeaves(on root: SCNNode) {
        if root.childNode(withName: "htGAALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAALeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softNoBowWrapBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGAABees(on root: SCNNode) {
        if root.childNode(withName: "htGAABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAABees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softNoBowWrapBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGAADew(on root: SCNNode) {
        if root.childNode(withName: "htGAADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAADew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softNoBowWrapBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGAAGrass(on root: SCNNode) {
        if root.childNode(withName: "htGAAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAAGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softNoBowWrapBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGAAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGAAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAAButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softNoBowWrapBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGAAStone(on root: SCNNode) {
        if root.childNode(withName: "htGAAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAAStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softNoBowWrapBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGAASoil(on root: SCNNode) {
        if root.childNode(withName: "htGAASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAASoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softNoBowWrapBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGAACloth(on root: SCNNode) {
        if root.childNode(withName: "htGAACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAACloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softNoBowWrapBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGAABase(on root: SCNNode) {
        if root.childNode(withName: "htGAABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAABase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softNoBowWrapBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGAAShadow(on root: SCNNode) {
        if root.childNode(withName: "htGAAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAAShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softNoBowWrapBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNoBowWrapBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
