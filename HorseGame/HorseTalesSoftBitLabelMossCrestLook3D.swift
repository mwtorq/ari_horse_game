import SceneKit
import UIKit

/// Soft HT SoftBitLabelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBitLabelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHZSBlooms(on: root)
        addHZSStems(on: root)
        addHZSLeaves(on: root)
        addHZSBees(on: root)
        addHZSDew(on: root)
        addHZSGrass(on: root)
        addHZSButterfly(on: root)
        addHZSStone(on: root)
        addHZSSoil(on: root)
        addHZSCloth(on: root)
        addHZSBase(on: root)
        addHZSShadow(on: root)
        polishSoftBitLabelMossCrestMaterials(on: root)
    }

    private static func addHZSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHZSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZSBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBitLabelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHZSStems(on root: SCNNode) {
        if root.childNode(withName: "htHZSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZSStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBitLabelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHZSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHZSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZSLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBitLabelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHZSBees(on root: SCNNode) {
        if root.childNode(withName: "htHZSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZSBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBitLabelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHZSDew(on root: SCNNode) {
        if root.childNode(withName: "htHZSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZSDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBitLabelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHZSGrass(on root: SCNNode) {
        if root.childNode(withName: "htHZSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZSGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBitLabelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHZSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHZSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZSButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBitLabelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHZSStone(on root: SCNNode) {
        if root.childNode(withName: "htHZSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZSStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBitLabelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHZSSoil(on root: SCNNode) {
        if root.childNode(withName: "htHZSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZSSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBitLabelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHZSCloth(on root: SCNNode) {
        if root.childNode(withName: "htHZSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZSCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBitLabelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHZSBase(on root: SCNNode) {
        if root.childNode(withName: "htHZSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZSBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBitLabelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHZSShadow(on root: SCNNode) {
        if root.childNode(withName: "htHZSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZSShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBitLabelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBitLabelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
