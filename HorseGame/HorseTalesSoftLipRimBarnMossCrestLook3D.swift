import SceneKit
import UIKit

/// Soft HT SoftLipRimBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLipRimBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKLSBlooms(on: root)
        addKLSStems(on: root)
        addKLSLeaves(on: root)
        addKLSBees(on: root)
        addKLSDew(on: root)
        addKLSGrass(on: root)
        addKLSButterfly(on: root)
        addKLSStone(on: root)
        addKLSSoil(on: root)
        addKLSCloth(on: root)
        addKLSBase(on: root)
        addKLSShadow(on: root)
        polishSoftLipRimBarnMossCrestMaterials(on: root)
    }

    private static func addKLSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKLSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLSBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softLipRimBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKLSStems(on root: SCNNode) {
        if root.childNode(withName: "htKLSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLSStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softLipRimBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKLSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKLSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLSLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softLipRimBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKLSBees(on root: SCNNode) {
        if root.childNode(withName: "htKLSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLSBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softLipRimBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKLSDew(on root: SCNNode) {
        if root.childNode(withName: "htKLSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLSDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softLipRimBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKLSGrass(on root: SCNNode) {
        if root.childNode(withName: "htKLSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLSGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softLipRimBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKLSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKLSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLSButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softLipRimBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKLSStone(on root: SCNNode) {
        if root.childNode(withName: "htKLSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLSStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softLipRimBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKLSSoil(on root: SCNNode) {
        if root.childNode(withName: "htKLSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLSSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLipRimBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKLSCloth(on root: SCNNode) {
        if root.childNode(withName: "htKLSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLSCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLipRimBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKLSBase(on root: SCNNode) {
        if root.childNode(withName: "htKLSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLSBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLipRimBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKLSShadow(on root: SCNNode) {
        if root.childNode(withName: "htKLSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLSShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLipRimBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLipRimBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
