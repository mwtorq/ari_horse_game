import SceneKit
import UIKit

/// Soft HT SoftEEEVacMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEEEVacMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCKSBlooms(on: root)
        addCKSStems(on: root)
        addCKSLeaves(on: root)
        addCKSBees(on: root)
        addCKSDew(on: root)
        addCKSGrass(on: root)
        addCKSButterfly(on: root)
        addCKSStone(on: root)
        addCKSSoil(on: root)
        addCKSCloth(on: root)
        addCKSBase(on: root)
        addCKSShadow(on: root)
        polishSoftEEEVacMossCrestMaterials(on: root)
    }

    private static func addCKSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCKSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKSBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softEEEVacMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCKSStems(on root: SCNNode) {
        if root.childNode(withName: "htCKSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKSStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softEEEVacMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCKSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCKSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKSLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softEEEVacMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCKSBees(on root: SCNNode) {
        if root.childNode(withName: "htCKSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKSBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softEEEVacMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCKSDew(on root: SCNNode) {
        if root.childNode(withName: "htCKSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKSDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softEEEVacMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCKSGrass(on root: SCNNode) {
        if root.childNode(withName: "htCKSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKSGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softEEEVacMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCKSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCKSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKSButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softEEEVacMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCKSStone(on root: SCNNode) {
        if root.childNode(withName: "htCKSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKSStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softEEEVacMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCKSSoil(on root: SCNNode) {
        if root.childNode(withName: "htCKSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKSSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEEEVacMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCKSCloth(on root: SCNNode) {
        if root.childNode(withName: "htCKSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKSCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEEEVacMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCKSBase(on root: SCNNode) {
        if root.childNode(withName: "htCKSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKSBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEEEVacMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCKSShadow(on root: SCNNode) {
        if root.childNode(withName: "htCKSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKSShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEEEVacMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEEEVacMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
