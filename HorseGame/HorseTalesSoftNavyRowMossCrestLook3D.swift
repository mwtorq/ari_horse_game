import SceneKit
import UIKit

/// Soft HT SoftNavyRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNavyRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addADLBlooms(on: root)
        addADLStems(on: root)
        addADLLeaves(on: root)
        addADLBees(on: root)
        addADLDew(on: root)
        addADLGrass(on: root)
        addADLButterfly(on: root)
        addADLStone(on: root)
        addADLSoil(on: root)
        addADLCloth(on: root)
        addADLBase(on: root)
        addADLShadow(on: root)
        polishSoftNavyRowMossCrestMaterials(on: root)
    }

    private static func addADLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htADLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADLBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softNavyRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addADLStems(on root: SCNNode) {
        if root.childNode(withName: "htADLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADLStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softNavyRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addADLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htADLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADLLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softNavyRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addADLBees(on root: SCNNode) {
        if root.childNode(withName: "htADLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADLBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softNavyRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addADLDew(on root: SCNNode) {
        if root.childNode(withName: "htADLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADLDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softNavyRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addADLGrass(on root: SCNNode) {
        if root.childNode(withName: "htADLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADLGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softNavyRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addADLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htADLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADLButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softNavyRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addADLStone(on root: SCNNode) {
        if root.childNode(withName: "htADLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADLStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softNavyRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addADLSoil(on root: SCNNode) {
        if root.childNode(withName: "htADLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADLSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softNavyRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addADLCloth(on root: SCNNode) {
        if root.childNode(withName: "htADLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADLCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softNavyRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addADLBase(on root: SCNNode) {
        if root.childNode(withName: "htADLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADLBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softNavyRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addADLShadow(on root: SCNNode) {
        if root.childNode(withName: "htADLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADLShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softNavyRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNavyRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
