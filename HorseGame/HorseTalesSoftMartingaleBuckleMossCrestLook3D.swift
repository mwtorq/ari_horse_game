import SceneKit
import UIKit

/// Soft HT SoftMartingaleBuckleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMartingaleBuckleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHXSBlooms(on: root)
        addHXSStems(on: root)
        addHXSLeaves(on: root)
        addHXSBees(on: root)
        addHXSDew(on: root)
        addHXSGrass(on: root)
        addHXSButterfly(on: root)
        addHXSStone(on: root)
        addHXSSoil(on: root)
        addHXSCloth(on: root)
        addHXSBase(on: root)
        addHXSShadow(on: root)
        polishSoftMartingaleBuckleMossCrestMaterials(on: root)
    }

    private static func addHXSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHXSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXSBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softMartingaleBuckleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHXSStems(on root: SCNNode) {
        if root.childNode(withName: "htHXSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXSStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softMartingaleBuckleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHXSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHXSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXSLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softMartingaleBuckleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHXSBees(on root: SCNNode) {
        if root.childNode(withName: "htHXSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXSBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softMartingaleBuckleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHXSDew(on root: SCNNode) {
        if root.childNode(withName: "htHXSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXSDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softMartingaleBuckleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHXSGrass(on root: SCNNode) {
        if root.childNode(withName: "htHXSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXSGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softMartingaleBuckleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHXSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHXSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXSButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softMartingaleBuckleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHXSStone(on root: SCNNode) {
        if root.childNode(withName: "htHXSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXSStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softMartingaleBuckleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHXSSoil(on root: SCNNode) {
        if root.childNode(withName: "htHXSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXSSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMartingaleBuckleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHXSCloth(on root: SCNNode) {
        if root.childNode(withName: "htHXSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXSCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMartingaleBuckleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHXSBase(on root: SCNNode) {
        if root.childNode(withName: "htHXSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXSBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMartingaleBuckleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHXSShadow(on root: SCNNode) {
        if root.childNode(withName: "htHXSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXSShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMartingaleBuckleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMartingaleBuckleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
