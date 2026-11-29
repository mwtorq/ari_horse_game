import SceneKit
import UIKit

/// Soft HT SoftSleeveProtectorMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSleeveProtectorMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEHSBlooms(on: root)
        addEHSStems(on: root)
        addEHSLeaves(on: root)
        addEHSBees(on: root)
        addEHSDew(on: root)
        addEHSGrass(on: root)
        addEHSButterfly(on: root)
        addEHSStone(on: root)
        addEHSSoil(on: root)
        addEHSCloth(on: root)
        addEHSBase(on: root)
        addEHSShadow(on: root)
        polishSoftSleeveProtectorMossCrestMaterials(on: root)
    }

    private static func addEHSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEHSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHSBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSleeveProtectorMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEHSStems(on root: SCNNode) {
        if root.childNode(withName: "htEHSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHSStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSleeveProtectorMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEHSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEHSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHSLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSleeveProtectorMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEHSBees(on root: SCNNode) {
        if root.childNode(withName: "htEHSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHSBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSleeveProtectorMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEHSDew(on root: SCNNode) {
        if root.childNode(withName: "htEHSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHSDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSleeveProtectorMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEHSGrass(on root: SCNNode) {
        if root.childNode(withName: "htEHSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHSGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSleeveProtectorMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEHSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEHSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHSButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSleeveProtectorMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEHSStone(on root: SCNNode) {
        if root.childNode(withName: "htEHSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHSStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSleeveProtectorMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEHSSoil(on root: SCNNode) {
        if root.childNode(withName: "htEHSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHSSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSleeveProtectorMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEHSCloth(on root: SCNNode) {
        if root.childNode(withName: "htEHSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHSCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSleeveProtectorMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEHSBase(on root: SCNNode) {
        if root.childNode(withName: "htEHSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHSBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSleeveProtectorMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEHSShadow(on root: SCNNode) {
        if root.childNode(withName: "htEHSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHSShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSleeveProtectorMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSleeveProtectorMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
