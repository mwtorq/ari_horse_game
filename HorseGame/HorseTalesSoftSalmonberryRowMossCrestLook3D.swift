import SceneKit
import UIKit

/// Soft HT SoftSalmonberryRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSalmonberryRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAKZBlooms(on: root)
        addAKZStems(on: root)
        addAKZLeaves(on: root)
        addAKZBees(on: root)
        addAKZDew(on: root)
        addAKZGrass(on: root)
        addAKZButterfly(on: root)
        addAKZStone(on: root)
        addAKZSoil(on: root)
        addAKZCloth(on: root)
        addAKZBase(on: root)
        addAKZShadow(on: root)
        polishSoftSalmonberryRowMossCrestMaterials(on: root)
    }

    private static func addAKZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAKZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKZBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSalmonberryRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAKZStems(on root: SCNNode) {
        if root.childNode(withName: "htAKZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKZStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSalmonberryRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAKZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAKZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKZLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSalmonberryRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAKZBees(on root: SCNNode) {
        if root.childNode(withName: "htAKZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKZBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSalmonberryRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAKZDew(on root: SCNNode) {
        if root.childNode(withName: "htAKZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKZDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSalmonberryRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAKZGrass(on root: SCNNode) {
        if root.childNode(withName: "htAKZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKZGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSalmonberryRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAKZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAKZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKZButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSalmonberryRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAKZStone(on root: SCNNode) {
        if root.childNode(withName: "htAKZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKZStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSalmonberryRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAKZSoil(on root: SCNNode) {
        if root.childNode(withName: "htAKZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKZSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSalmonberryRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAKZCloth(on root: SCNNode) {
        if root.childNode(withName: "htAKZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKZCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSalmonberryRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAKZBase(on root: SCNNode) {
        if root.childNode(withName: "htAKZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKZBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSalmonberryRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAKZShadow(on root: SCNNode) {
        if root.childNode(withName: "htAKZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKZShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSalmonberryRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSalmonberryRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
