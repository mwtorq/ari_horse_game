import SceneKit
import UIKit

/// Soft HT SoftBootLegSizeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBootLegSizeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHTSBlooms(on: root)
        addHTSStems(on: root)
        addHTSLeaves(on: root)
        addHTSBees(on: root)
        addHTSDew(on: root)
        addHTSGrass(on: root)
        addHTSButterfly(on: root)
        addHTSStone(on: root)
        addHTSSoil(on: root)
        addHTSCloth(on: root)
        addHTSBase(on: root)
        addHTSShadow(on: root)
        polishSoftBootLegSizeMossCrestMaterials(on: root)
    }

    private static func addHTSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHTSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTSBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBootLegSizeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHTSStems(on root: SCNNode) {
        if root.childNode(withName: "htHTSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTSStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBootLegSizeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHTSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHTSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTSLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBootLegSizeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHTSBees(on root: SCNNode) {
        if root.childNode(withName: "htHTSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTSBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBootLegSizeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHTSDew(on root: SCNNode) {
        if root.childNode(withName: "htHTSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTSDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBootLegSizeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHTSGrass(on root: SCNNode) {
        if root.childNode(withName: "htHTSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTSGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBootLegSizeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHTSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHTSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTSButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBootLegSizeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHTSStone(on root: SCNNode) {
        if root.childNode(withName: "htHTSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTSStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBootLegSizeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHTSSoil(on root: SCNNode) {
        if root.childNode(withName: "htHTSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTSSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBootLegSizeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHTSCloth(on root: SCNNode) {
        if root.childNode(withName: "htHTSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTSCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBootLegSizeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHTSBase(on root: SCNNode) {
        if root.childNode(withName: "htHTSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTSBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBootLegSizeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHTSShadow(on root: SCNNode) {
        if root.childNode(withName: "htHTSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTSShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBootLegSizeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBootLegSizeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
