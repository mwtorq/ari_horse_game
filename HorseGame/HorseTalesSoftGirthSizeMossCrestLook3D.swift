import SceneKit
import UIKit

/// Soft HT SoftGirthSizeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGirthSizeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBECBlooms(on: root)
        addBECStems(on: root)
        addBECLeaves(on: root)
        addBECBees(on: root)
        addBECDew(on: root)
        addBECGrass(on: root)
        addBECButterfly(on: root)
        addBECStone(on: root)
        addBECSoil(on: root)
        addBECCloth(on: root)
        addBECBase(on: root)
        addBECShadow(on: root)
        polishSoftGirthSizeMossCrestMaterials(on: root)
    }

    private static func addBECBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBECBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBECBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softGirthSizeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBECStems(on root: SCNNode) {
        if root.childNode(withName: "htBECStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBECStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softGirthSizeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBECLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBECLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBECLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softGirthSizeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBECBees(on root: SCNNode) {
        if root.childNode(withName: "htBECBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBECBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softGirthSizeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBECDew(on root: SCNNode) {
        if root.childNode(withName: "htBECDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBECDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softGirthSizeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBECGrass(on root: SCNNode) {
        if root.childNode(withName: "htBECGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBECGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softGirthSizeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBECButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBECButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBECButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softGirthSizeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBECStone(on root: SCNNode) {
        if root.childNode(withName: "htBECStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBECStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softGirthSizeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBECSoil(on root: SCNNode) {
        if root.childNode(withName: "htBECSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBECSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGirthSizeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBECCloth(on root: SCNNode) {
        if root.childNode(withName: "htBECCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBECCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGirthSizeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBECBase(on root: SCNNode) {
        if root.childNode(withName: "htBECBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBECBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGirthSizeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBECShadow(on root: SCNNode) {
        if root.childNode(withName: "htBECShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBECShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGirthSizeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGirthSizeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
