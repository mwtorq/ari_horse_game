import SceneKit
import UIKit

/// Soft HT SoftFoxtailMilletRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFoxtailMilletRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAEVBlooms(on: root)
        addAEVStems(on: root)
        addAEVLeaves(on: root)
        addAEVBees(on: root)
        addAEVDew(on: root)
        addAEVGrass(on: root)
        addAEVButterfly(on: root)
        addAEVStone(on: root)
        addAEVSoil(on: root)
        addAEVCloth(on: root)
        addAEVBase(on: root)
        addAEVShadow(on: root)
        polishSoftFoxtailMilletRowMossCrestMaterials(on: root)
    }

    private static func addAEVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAEVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEVBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softFoxtailMilletRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAEVStems(on root: SCNNode) {
        if root.childNode(withName: "htAEVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEVStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softFoxtailMilletRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAEVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAEVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEVLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softFoxtailMilletRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAEVBees(on root: SCNNode) {
        if root.childNode(withName: "htAEVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEVBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softFoxtailMilletRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAEVDew(on root: SCNNode) {
        if root.childNode(withName: "htAEVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEVDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softFoxtailMilletRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAEVGrass(on root: SCNNode) {
        if root.childNode(withName: "htAEVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEVGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softFoxtailMilletRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAEVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAEVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEVButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softFoxtailMilletRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAEVStone(on root: SCNNode) {
        if root.childNode(withName: "htAEVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEVStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softFoxtailMilletRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAEVSoil(on root: SCNNode) {
        if root.childNode(withName: "htAEVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEVSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFoxtailMilletRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAEVCloth(on root: SCNNode) {
        if root.childNode(withName: "htAEVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEVCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFoxtailMilletRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAEVBase(on root: SCNNode) {
        if root.childNode(withName: "htAEVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEVBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFoxtailMilletRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAEVShadow(on root: SCNNode) {
        if root.childNode(withName: "htAEVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEVShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFoxtailMilletRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFoxtailMilletRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
