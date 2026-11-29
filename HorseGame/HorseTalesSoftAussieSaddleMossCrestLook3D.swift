import SceneKit
import UIKit

/// Soft HT SoftAussieSaddleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAussieSaddleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAXSBlooms(on: root)
        addAXSStems(on: root)
        addAXSLeaves(on: root)
        addAXSBees(on: root)
        addAXSDew(on: root)
        addAXSGrass(on: root)
        addAXSButterfly(on: root)
        addAXSStone(on: root)
        addAXSSoil(on: root)
        addAXSCloth(on: root)
        addAXSBase(on: root)
        addAXSShadow(on: root)
        polishSoftAussieSaddleMossCrestMaterials(on: root)
    }

    private static func addAXSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAXSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXSBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softAussieSaddleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAXSStems(on root: SCNNode) {
        if root.childNode(withName: "htAXSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXSStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softAussieSaddleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAXSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAXSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXSLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softAussieSaddleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAXSBees(on root: SCNNode) {
        if root.childNode(withName: "htAXSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXSBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softAussieSaddleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAXSDew(on root: SCNNode) {
        if root.childNode(withName: "htAXSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXSDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softAussieSaddleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAXSGrass(on root: SCNNode) {
        if root.childNode(withName: "htAXSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXSGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softAussieSaddleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAXSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAXSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXSButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softAussieSaddleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAXSStone(on root: SCNNode) {
        if root.childNode(withName: "htAXSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXSStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softAussieSaddleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAXSSoil(on root: SCNNode) {
        if root.childNode(withName: "htAXSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXSSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softAussieSaddleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAXSCloth(on root: SCNNode) {
        if root.childNode(withName: "htAXSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXSCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softAussieSaddleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAXSBase(on root: SCNNode) {
        if root.childNode(withName: "htAXSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXSBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softAussieSaddleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAXSShadow(on root: SCNNode) {
        if root.childNode(withName: "htAXSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXSShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softAussieSaddleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAussieSaddleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
