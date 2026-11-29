import SceneKit
import UIKit

/// Soft HT SoftStablePhoneMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStablePhoneMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGSCBlooms(on: root)
        addGSCStems(on: root)
        addGSCLeaves(on: root)
        addGSCBees(on: root)
        addGSCDew(on: root)
        addGSCGrass(on: root)
        addGSCButterfly(on: root)
        addGSCStone(on: root)
        addGSCSoil(on: root)
        addGSCCloth(on: root)
        addGSCBase(on: root)
        addGSCShadow(on: root)
        polishSoftStablePhoneMossCrestMaterials(on: root)
    }

    private static func addGSCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGSCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSCBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softStablePhoneMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGSCStems(on root: SCNNode) {
        if root.childNode(withName: "htGSCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSCStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softStablePhoneMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGSCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGSCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSCLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softStablePhoneMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGSCBees(on root: SCNNode) {
        if root.childNode(withName: "htGSCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSCBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softStablePhoneMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGSCDew(on root: SCNNode) {
        if root.childNode(withName: "htGSCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSCDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softStablePhoneMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGSCGrass(on root: SCNNode) {
        if root.childNode(withName: "htGSCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSCGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softStablePhoneMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGSCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGSCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSCButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softStablePhoneMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGSCStone(on root: SCNNode) {
        if root.childNode(withName: "htGSCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSCStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softStablePhoneMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGSCSoil(on root: SCNNode) {
        if root.childNode(withName: "htGSCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSCSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStablePhoneMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGSCCloth(on root: SCNNode) {
        if root.childNode(withName: "htGSCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSCCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStablePhoneMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGSCBase(on root: SCNNode) {
        if root.childNode(withName: "htGSCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSCBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStablePhoneMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGSCShadow(on root: SCNNode) {
        if root.childNode(withName: "htGSCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSCShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStablePhoneMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStablePhoneMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
