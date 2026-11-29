import SceneKit
import UIKit

/// Soft HT SoftAromaticAsterCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAromaticAsterCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addArxBlooms(on: root)
        addArxStems(on: root)
        addArxLeaves(on: root)
        addArxBees(on: root)
        addArxDew(on: root)
        addArxGrass(on: root)
        addArxButterfly(on: root)
        addArxStone(on: root)
        addArxSoil(on: root)
        addArxCloth(on: root)
        addArxBase(on: root)
        addArxShadow(on: root)
        polishSoftAromaticAsterCrestMaterials(on: root)
    }

    private static func addArxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htArxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htArxBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softAromaticAsterCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addArxStems(on root: SCNNode) {
        if root.childNode(withName: "htArxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htArxStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softAromaticAsterCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addArxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htArxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htArxLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softAromaticAsterCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addArxBees(on root: SCNNode) {
        if root.childNode(withName: "htArxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htArxBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softAromaticAsterCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addArxDew(on root: SCNNode) {
        if root.childNode(withName: "htArxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htArxDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softAromaticAsterCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addArxGrass(on root: SCNNode) {
        if root.childNode(withName: "htArxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htArxGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softAromaticAsterCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addArxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htArxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htArxButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softAromaticAsterCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addArxStone(on root: SCNNode) {
        if root.childNode(withName: "htArxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htArxStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softAromaticAsterCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addArxSoil(on root: SCNNode) {
        if root.childNode(withName: "htArxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htArxSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAromaticAsterCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addArxCloth(on root: SCNNode) {
        if root.childNode(withName: "htArxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htArxCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAromaticAsterCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addArxBase(on root: SCNNode) {
        if root.childNode(withName: "htArxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htArxBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAromaticAsterCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addArxShadow(on root: SCNNode) {
        if root.childNode(withName: "htArxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htArxShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAromaticAsterCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAromaticAsterCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
