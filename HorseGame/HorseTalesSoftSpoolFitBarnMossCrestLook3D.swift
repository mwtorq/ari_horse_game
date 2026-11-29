import SceneKit
import UIKit

/// Soft HT SoftSpoolFitBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpoolFitBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKBMBlooms(on: root)
        addKBMStems(on: root)
        addKBMLeaves(on: root)
        addKBMBees(on: root)
        addKBMDew(on: root)
        addKBMGrass(on: root)
        addKBMButterfly(on: root)
        addKBMStone(on: root)
        addKBMSoil(on: root)
        addKBMCloth(on: root)
        addKBMBase(on: root)
        addKBMShadow(on: root)
        polishSoftSpoolFitBarnMossCrestMaterials(on: root)
    }

    private static func addKBMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKBMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBMBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpoolFitBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKBMStems(on root: SCNNode) {
        if root.childNode(withName: "htKBMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBMStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpoolFitBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKBMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKBMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBMLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpoolFitBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKBMBees(on root: SCNNode) {
        if root.childNode(withName: "htKBMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBMBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpoolFitBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKBMDew(on root: SCNNode) {
        if root.childNode(withName: "htKBMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBMDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpoolFitBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKBMGrass(on root: SCNNode) {
        if root.childNode(withName: "htKBMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBMGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpoolFitBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKBMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKBMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBMButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpoolFitBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKBMStone(on root: SCNNode) {
        if root.childNode(withName: "htKBMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBMStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpoolFitBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKBMSoil(on root: SCNNode) {
        if root.childNode(withName: "htKBMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBMSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSpoolFitBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKBMCloth(on root: SCNNode) {
        if root.childNode(withName: "htKBMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBMCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSpoolFitBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKBMBase(on root: SCNNode) {
        if root.childNode(withName: "htKBMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBMBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSpoolFitBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKBMShadow(on root: SCNNode) {
        if root.childNode(withName: "htKBMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBMShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSpoolFitBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpoolFitBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
