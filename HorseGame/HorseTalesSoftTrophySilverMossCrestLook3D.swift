import SceneKit
import UIKit

/// Soft HT SoftTrophySilverMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrophySilverMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIPSBlooms(on: root)
        addIPSStems(on: root)
        addIPSLeaves(on: root)
        addIPSBees(on: root)
        addIPSDew(on: root)
        addIPSGrass(on: root)
        addIPSButterfly(on: root)
        addIPSStone(on: root)
        addIPSSoil(on: root)
        addIPSCloth(on: root)
        addIPSBase(on: root)
        addIPSShadow(on: root)
        polishSoftTrophySilverMossCrestMaterials(on: root)
    }

    private static func addIPSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIPSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPSBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrophySilverMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIPSStems(on root: SCNNode) {
        if root.childNode(withName: "htIPSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPSStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrophySilverMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIPSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIPSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPSLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrophySilverMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIPSBees(on root: SCNNode) {
        if root.childNode(withName: "htIPSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPSBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrophySilverMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIPSDew(on root: SCNNode) {
        if root.childNode(withName: "htIPSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPSDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrophySilverMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIPSGrass(on root: SCNNode) {
        if root.childNode(withName: "htIPSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPSGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrophySilverMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIPSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIPSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPSButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrophySilverMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIPSStone(on root: SCNNode) {
        if root.childNode(withName: "htIPSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPSStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrophySilverMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIPSSoil(on root: SCNNode) {
        if root.childNode(withName: "htIPSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPSSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTrophySilverMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIPSCloth(on root: SCNNode) {
        if root.childNode(withName: "htIPSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPSCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTrophySilverMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIPSBase(on root: SCNNode) {
        if root.childNode(withName: "htIPSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPSBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTrophySilverMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIPSShadow(on root: SCNNode) {
        if root.childNode(withName: "htIPSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPSShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTrophySilverMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrophySilverMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
