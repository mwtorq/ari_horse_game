import SceneKit
import UIKit

/// Soft HT SoftPurslaneRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPurslaneRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAHXBlooms(on: root)
        addAHXStems(on: root)
        addAHXLeaves(on: root)
        addAHXBees(on: root)
        addAHXDew(on: root)
        addAHXGrass(on: root)
        addAHXButterfly(on: root)
        addAHXStone(on: root)
        addAHXSoil(on: root)
        addAHXCloth(on: root)
        addAHXBase(on: root)
        addAHXShadow(on: root)
        polishSoftPurslaneRowMossCrestMaterials(on: root)
    }

    private static func addAHXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAHXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHXBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softPurslaneRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAHXStems(on root: SCNNode) {
        if root.childNode(withName: "htAHXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHXStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softPurslaneRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAHXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAHXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHXLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softPurslaneRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAHXBees(on root: SCNNode) {
        if root.childNode(withName: "htAHXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHXBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softPurslaneRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAHXDew(on root: SCNNode) {
        if root.childNode(withName: "htAHXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHXDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softPurslaneRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAHXGrass(on root: SCNNode) {
        if root.childNode(withName: "htAHXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHXGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softPurslaneRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAHXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAHXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHXButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softPurslaneRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAHXStone(on root: SCNNode) {
        if root.childNode(withName: "htAHXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHXStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softPurslaneRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAHXSoil(on root: SCNNode) {
        if root.childNode(withName: "htAHXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHXSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPurslaneRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAHXCloth(on root: SCNNode) {
        if root.childNode(withName: "htAHXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHXCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPurslaneRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAHXBase(on root: SCNNode) {
        if root.childNode(withName: "htAHXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHXBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPurslaneRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAHXShadow(on root: SCNNode) {
        if root.childNode(withName: "htAHXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHXShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPurslaneRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPurslaneRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
