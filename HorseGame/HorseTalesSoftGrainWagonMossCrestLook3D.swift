import SceneKit
import UIKit

/// Soft HT SoftGrainWagonMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGrainWagonMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBZSBlooms(on: root)
        addBZSStems(on: root)
        addBZSLeaves(on: root)
        addBZSBees(on: root)
        addBZSDew(on: root)
        addBZSGrass(on: root)
        addBZSButterfly(on: root)
        addBZSStone(on: root)
        addBZSSoil(on: root)
        addBZSCloth(on: root)
        addBZSBase(on: root)
        addBZSShadow(on: root)
        polishSoftGrainWagonMossCrestMaterials(on: root)
    }

    private static func addBZSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBZSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZSBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softGrainWagonMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBZSStems(on root: SCNNode) {
        if root.childNode(withName: "htBZSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZSStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softGrainWagonMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBZSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBZSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZSLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softGrainWagonMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBZSBees(on root: SCNNode) {
        if root.childNode(withName: "htBZSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZSBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softGrainWagonMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBZSDew(on root: SCNNode) {
        if root.childNode(withName: "htBZSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZSDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softGrainWagonMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBZSGrass(on root: SCNNode) {
        if root.childNode(withName: "htBZSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZSGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softGrainWagonMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBZSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBZSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZSButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softGrainWagonMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBZSStone(on root: SCNNode) {
        if root.childNode(withName: "htBZSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZSStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softGrainWagonMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBZSSoil(on root: SCNNode) {
        if root.childNode(withName: "htBZSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZSSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGrainWagonMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBZSCloth(on root: SCNNode) {
        if root.childNode(withName: "htBZSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZSCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGrainWagonMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBZSBase(on root: SCNNode) {
        if root.childNode(withName: "htBZSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZSBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGrainWagonMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBZSShadow(on root: SCNNode) {
        if root.childNode(withName: "htBZSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZSShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGrainWagonMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGrainWagonMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
