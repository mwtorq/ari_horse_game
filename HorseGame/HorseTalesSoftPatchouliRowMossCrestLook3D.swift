import SceneKit
import UIKit

/// Soft HT SoftPatchouliRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPatchouliRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAGSBlooms(on: root)
        addAGSStems(on: root)
        addAGSLeaves(on: root)
        addAGSBees(on: root)
        addAGSDew(on: root)
        addAGSGrass(on: root)
        addAGSButterfly(on: root)
        addAGSStone(on: root)
        addAGSSoil(on: root)
        addAGSCloth(on: root)
        addAGSBase(on: root)
        addAGSShadow(on: root)
        polishSoftPatchouliRowMossCrestMaterials(on: root)
    }

    private static func addAGSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAGSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGSBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softPatchouliRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAGSStems(on root: SCNNode) {
        if root.childNode(withName: "htAGSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGSStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softPatchouliRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAGSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAGSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGSLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softPatchouliRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAGSBees(on root: SCNNode) {
        if root.childNode(withName: "htAGSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGSBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softPatchouliRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAGSDew(on root: SCNNode) {
        if root.childNode(withName: "htAGSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGSDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softPatchouliRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAGSGrass(on root: SCNNode) {
        if root.childNode(withName: "htAGSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGSGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softPatchouliRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAGSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAGSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGSButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softPatchouliRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAGSStone(on root: SCNNode) {
        if root.childNode(withName: "htAGSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGSStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softPatchouliRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAGSSoil(on root: SCNNode) {
        if root.childNode(withName: "htAGSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGSSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPatchouliRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAGSCloth(on root: SCNNode) {
        if root.childNode(withName: "htAGSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGSCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPatchouliRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAGSBase(on root: SCNNode) {
        if root.childNode(withName: "htAGSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGSBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPatchouliRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAGSShadow(on root: SCNNode) {
        if root.childNode(withName: "htAGSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGSShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPatchouliRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPatchouliRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
