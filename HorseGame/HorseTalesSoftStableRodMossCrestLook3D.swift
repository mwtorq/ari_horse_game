import SceneKit
import UIKit

/// Soft HT SoftStableRodMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStableRodMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGQMBlooms(on: root)
        addGQMStems(on: root)
        addGQMLeaves(on: root)
        addGQMBees(on: root)
        addGQMDew(on: root)
        addGQMGrass(on: root)
        addGQMButterfly(on: root)
        addGQMStone(on: root)
        addGQMSoil(on: root)
        addGQMCloth(on: root)
        addGQMBase(on: root)
        addGQMShadow(on: root)
        polishSoftStableRodMossCrestMaterials(on: root)
    }

    private static func addGQMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGQMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQMBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softStableRodMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGQMStems(on root: SCNNode) {
        if root.childNode(withName: "htGQMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQMStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softStableRodMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGQMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGQMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQMLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softStableRodMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGQMBees(on root: SCNNode) {
        if root.childNode(withName: "htGQMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQMBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softStableRodMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGQMDew(on root: SCNNode) {
        if root.childNode(withName: "htGQMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQMDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softStableRodMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGQMGrass(on root: SCNNode) {
        if root.childNode(withName: "htGQMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQMGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softStableRodMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGQMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGQMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQMButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softStableRodMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGQMStone(on root: SCNNode) {
        if root.childNode(withName: "htGQMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQMStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softStableRodMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGQMSoil(on root: SCNNode) {
        if root.childNode(withName: "htGQMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQMSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStableRodMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGQMCloth(on root: SCNNode) {
        if root.childNode(withName: "htGQMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQMCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStableRodMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGQMBase(on root: SCNNode) {
        if root.childNode(withName: "htGQMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQMBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStableRodMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGQMShadow(on root: SCNNode) {
        if root.childNode(withName: "htGQMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQMShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStableRodMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStableRodMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
