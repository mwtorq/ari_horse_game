import SceneKit
import UIKit

/// Soft HT SoftPearRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPearRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAJXBlooms(on: root)
        addAJXStems(on: root)
        addAJXLeaves(on: root)
        addAJXBees(on: root)
        addAJXDew(on: root)
        addAJXGrass(on: root)
        addAJXButterfly(on: root)
        addAJXStone(on: root)
        addAJXSoil(on: root)
        addAJXCloth(on: root)
        addAJXBase(on: root)
        addAJXShadow(on: root)
        polishSoftPearRowMossCrestMaterials(on: root)
    }

    private static func addAJXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAJXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJXBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softPearRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAJXStems(on root: SCNNode) {
        if root.childNode(withName: "htAJXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJXStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softPearRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAJXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAJXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJXLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softPearRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAJXBees(on root: SCNNode) {
        if root.childNode(withName: "htAJXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJXBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softPearRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAJXDew(on root: SCNNode) {
        if root.childNode(withName: "htAJXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJXDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softPearRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAJXGrass(on root: SCNNode) {
        if root.childNode(withName: "htAJXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJXGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softPearRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAJXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAJXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJXButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softPearRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAJXStone(on root: SCNNode) {
        if root.childNode(withName: "htAJXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJXStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softPearRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAJXSoil(on root: SCNNode) {
        if root.childNode(withName: "htAJXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJXSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPearRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAJXCloth(on root: SCNNode) {
        if root.childNode(withName: "htAJXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJXCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPearRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAJXBase(on root: SCNNode) {
        if root.childNode(withName: "htAJXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJXBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPearRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAJXShadow(on root: SCNNode) {
        if root.childNode(withName: "htAJXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJXShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPearRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPearRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
