import SceneKit
import UIKit

/// Soft HT SoftGirthKeeperMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGirthKeeperMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAYNBlooms(on: root)
        addAYNStems(on: root)
        addAYNLeaves(on: root)
        addAYNBees(on: root)
        addAYNDew(on: root)
        addAYNGrass(on: root)
        addAYNButterfly(on: root)
        addAYNStone(on: root)
        addAYNSoil(on: root)
        addAYNCloth(on: root)
        addAYNBase(on: root)
        addAYNShadow(on: root)
        polishSoftGirthKeeperMossCrestMaterials(on: root)
    }

    private static func addAYNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAYNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYNBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softGirthKeeperMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAYNStems(on root: SCNNode) {
        if root.childNode(withName: "htAYNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYNStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softGirthKeeperMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAYNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAYNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYNLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softGirthKeeperMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAYNBees(on root: SCNNode) {
        if root.childNode(withName: "htAYNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYNBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softGirthKeeperMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAYNDew(on root: SCNNode) {
        if root.childNode(withName: "htAYNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYNDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softGirthKeeperMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAYNGrass(on root: SCNNode) {
        if root.childNode(withName: "htAYNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYNGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softGirthKeeperMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAYNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAYNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYNButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softGirthKeeperMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAYNStone(on root: SCNNode) {
        if root.childNode(withName: "htAYNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYNStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softGirthKeeperMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAYNSoil(on root: SCNNode) {
        if root.childNode(withName: "htAYNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYNSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGirthKeeperMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAYNCloth(on root: SCNNode) {
        if root.childNode(withName: "htAYNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYNCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGirthKeeperMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAYNBase(on root: SCNNode) {
        if root.childNode(withName: "htAYNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYNBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGirthKeeperMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAYNShadow(on root: SCNNode) {
        if root.childNode(withName: "htAYNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYNShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGirthKeeperMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGirthKeeperMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
