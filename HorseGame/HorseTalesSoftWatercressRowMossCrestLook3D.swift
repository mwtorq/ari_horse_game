import SceneKit
import UIKit

/// Soft HT SoftWatercressRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWatercressRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAILBlooms(on: root)
        addAILStems(on: root)
        addAILLeaves(on: root)
        addAILBees(on: root)
        addAILDew(on: root)
        addAILGrass(on: root)
        addAILButterfly(on: root)
        addAILStone(on: root)
        addAILSoil(on: root)
        addAILCloth(on: root)
        addAILBase(on: root)
        addAILShadow(on: root)
        polishSoftWatercressRowMossCrestMaterials(on: root)
    }

    private static func addAILBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAILBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAILBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softWatercressRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAILStems(on root: SCNNode) {
        if root.childNode(withName: "htAILStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAILStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softWatercressRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAILLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAILLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAILLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softWatercressRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAILBees(on root: SCNNode) {
        if root.childNode(withName: "htAILBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAILBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softWatercressRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAILDew(on root: SCNNode) {
        if root.childNode(withName: "htAILDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAILDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softWatercressRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAILGrass(on root: SCNNode) {
        if root.childNode(withName: "htAILGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAILGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softWatercressRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAILButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAILButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAILButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softWatercressRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAILStone(on root: SCNNode) {
        if root.childNode(withName: "htAILStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAILStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softWatercressRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAILSoil(on root: SCNNode) {
        if root.childNode(withName: "htAILSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAILSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWatercressRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAILCloth(on root: SCNNode) {
        if root.childNode(withName: "htAILCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAILCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWatercressRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAILBase(on root: SCNNode) {
        if root.childNode(withName: "htAILBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAILBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWatercressRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAILShadow(on root: SCNNode) {
        if root.childNode(withName: "htAILShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAILShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWatercressRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWatercressRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
