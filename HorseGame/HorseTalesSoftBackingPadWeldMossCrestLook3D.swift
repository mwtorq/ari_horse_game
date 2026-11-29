import SceneKit
import UIKit

/// Soft HT SoftBackingPadWeldMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBackingPadWeldMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEKSBlooms(on: root)
        addEKSStems(on: root)
        addEKSLeaves(on: root)
        addEKSBees(on: root)
        addEKSDew(on: root)
        addEKSGrass(on: root)
        addEKSButterfly(on: root)
        addEKSStone(on: root)
        addEKSSoil(on: root)
        addEKSCloth(on: root)
        addEKSBase(on: root)
        addEKSShadow(on: root)
        polishSoftBackingPadWeldMossCrestMaterials(on: root)
    }

    private static func addEKSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEKSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKSBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBackingPadWeldMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEKSStems(on root: SCNNode) {
        if root.childNode(withName: "htEKSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKSStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBackingPadWeldMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEKSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEKSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKSLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBackingPadWeldMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEKSBees(on root: SCNNode) {
        if root.childNode(withName: "htEKSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKSBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBackingPadWeldMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEKSDew(on root: SCNNode) {
        if root.childNode(withName: "htEKSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKSDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBackingPadWeldMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEKSGrass(on root: SCNNode) {
        if root.childNode(withName: "htEKSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKSGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBackingPadWeldMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEKSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEKSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKSButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBackingPadWeldMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEKSStone(on root: SCNNode) {
        if root.childNode(withName: "htEKSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKSStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBackingPadWeldMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEKSSoil(on root: SCNNode) {
        if root.childNode(withName: "htEKSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKSSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBackingPadWeldMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEKSCloth(on root: SCNNode) {
        if root.childNode(withName: "htEKSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKSCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBackingPadWeldMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEKSBase(on root: SCNNode) {
        if root.childNode(withName: "htEKSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKSBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBackingPadWeldMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEKSShadow(on root: SCNNode) {
        if root.childNode(withName: "htEKSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKSShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBackingPadWeldMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBackingPadWeldMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
