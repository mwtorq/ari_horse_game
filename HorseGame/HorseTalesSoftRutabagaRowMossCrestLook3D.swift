import SceneKit
import UIKit

/// Soft HT SoftRutabagaRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRutabagaRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAIVBlooms(on: root)
        addAIVStems(on: root)
        addAIVLeaves(on: root)
        addAIVBees(on: root)
        addAIVDew(on: root)
        addAIVGrass(on: root)
        addAIVButterfly(on: root)
        addAIVStone(on: root)
        addAIVSoil(on: root)
        addAIVCloth(on: root)
        addAIVBase(on: root)
        addAIVShadow(on: root)
        polishSoftRutabagaRowMossCrestMaterials(on: root)
    }

    private static func addAIVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAIVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIVBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softRutabagaRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAIVStems(on root: SCNNode) {
        if root.childNode(withName: "htAIVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIVStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softRutabagaRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAIVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAIVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIVLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softRutabagaRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAIVBees(on root: SCNNode) {
        if root.childNode(withName: "htAIVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIVBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softRutabagaRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAIVDew(on root: SCNNode) {
        if root.childNode(withName: "htAIVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIVDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softRutabagaRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAIVGrass(on root: SCNNode) {
        if root.childNode(withName: "htAIVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIVGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softRutabagaRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAIVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAIVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIVButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softRutabagaRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAIVStone(on root: SCNNode) {
        if root.childNode(withName: "htAIVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIVStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softRutabagaRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAIVSoil(on root: SCNNode) {
        if root.childNode(withName: "htAIVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIVSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRutabagaRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAIVCloth(on root: SCNNode) {
        if root.childNode(withName: "htAIVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIVCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRutabagaRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAIVBase(on root: SCNNode) {
        if root.childNode(withName: "htAIVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIVBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRutabagaRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAIVShadow(on root: SCNNode) {
        if root.childNode(withName: "htAIVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIVShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRutabagaRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRutabagaRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
