import SceneKit
import UIKit

/// Soft HT SoftRoperWhitneyMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRoperWhitneyMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEWCBlooms(on: root)
        addEWCStems(on: root)
        addEWCLeaves(on: root)
        addEWCBees(on: root)
        addEWCDew(on: root)
        addEWCGrass(on: root)
        addEWCButterfly(on: root)
        addEWCStone(on: root)
        addEWCSoil(on: root)
        addEWCCloth(on: root)
        addEWCBase(on: root)
        addEWCShadow(on: root)
        polishSoftRoperWhitneyMossCrestMaterials(on: root)
    }

    private static func addEWCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEWCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWCBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softRoperWhitneyMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEWCStems(on root: SCNNode) {
        if root.childNode(withName: "htEWCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWCStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softRoperWhitneyMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEWCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEWCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWCLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softRoperWhitneyMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEWCBees(on root: SCNNode) {
        if root.childNode(withName: "htEWCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWCBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softRoperWhitneyMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEWCDew(on root: SCNNode) {
        if root.childNode(withName: "htEWCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWCDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softRoperWhitneyMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEWCGrass(on root: SCNNode) {
        if root.childNode(withName: "htEWCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWCGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softRoperWhitneyMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEWCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEWCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWCButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softRoperWhitneyMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEWCStone(on root: SCNNode) {
        if root.childNode(withName: "htEWCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWCStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softRoperWhitneyMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEWCSoil(on root: SCNNode) {
        if root.childNode(withName: "htEWCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWCSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRoperWhitneyMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEWCCloth(on root: SCNNode) {
        if root.childNode(withName: "htEWCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWCCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRoperWhitneyMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEWCBase(on root: SCNNode) {
        if root.childNode(withName: "htEWCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWCBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRoperWhitneyMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEWCShadow(on root: SCNNode) {
        if root.childNode(withName: "htEWCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWCShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRoperWhitneyMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRoperWhitneyMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
