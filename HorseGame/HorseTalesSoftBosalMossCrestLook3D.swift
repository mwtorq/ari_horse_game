import SceneKit
import UIKit

/// Soft HT SoftBosalMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBosalMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAWNBlooms(on: root)
        addAWNStems(on: root)
        addAWNLeaves(on: root)
        addAWNBees(on: root)
        addAWNDew(on: root)
        addAWNGrass(on: root)
        addAWNButterfly(on: root)
        addAWNStone(on: root)
        addAWNSoil(on: root)
        addAWNCloth(on: root)
        addAWNBase(on: root)
        addAWNShadow(on: root)
        polishSoftBosalMossCrestMaterials(on: root)
    }

    private static func addAWNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAWNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWNBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softBosalMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAWNStems(on root: SCNNode) {
        if root.childNode(withName: "htAWNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWNStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softBosalMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAWNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAWNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWNLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softBosalMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAWNBees(on root: SCNNode) {
        if root.childNode(withName: "htAWNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWNBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softBosalMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAWNDew(on root: SCNNode) {
        if root.childNode(withName: "htAWNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWNDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softBosalMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAWNGrass(on root: SCNNode) {
        if root.childNode(withName: "htAWNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWNGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softBosalMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAWNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAWNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWNButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softBosalMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAWNStone(on root: SCNNode) {
        if root.childNode(withName: "htAWNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWNStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softBosalMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAWNSoil(on root: SCNNode) {
        if root.childNode(withName: "htAWNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWNSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBosalMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAWNCloth(on root: SCNNode) {
        if root.childNode(withName: "htAWNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWNCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBosalMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAWNBase(on root: SCNNode) {
        if root.childNode(withName: "htAWNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWNBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBosalMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAWNShadow(on root: SCNNode) {
        if root.childNode(withName: "htAWNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWNShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBosalMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBosalMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
