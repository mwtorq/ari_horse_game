import SceneKit
import UIKit

/// Soft HT SoftLentilRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLentilRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addADHBlooms(on: root)
        addADHStems(on: root)
        addADHLeaves(on: root)
        addADHBees(on: root)
        addADHDew(on: root)
        addADHGrass(on: root)
        addADHButterfly(on: root)
        addADHStone(on: root)
        addADHSoil(on: root)
        addADHCloth(on: root)
        addADHBase(on: root)
        addADHShadow(on: root)
        polishSoftLentilRowMossCrestMaterials(on: root)
    }

    private static func addADHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htADHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADHBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softLentilRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addADHStems(on root: SCNNode) {
        if root.childNode(withName: "htADHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADHStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softLentilRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addADHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htADHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADHLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softLentilRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addADHBees(on root: SCNNode) {
        if root.childNode(withName: "htADHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADHBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softLentilRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addADHDew(on root: SCNNode) {
        if root.childNode(withName: "htADHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADHDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softLentilRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addADHGrass(on root: SCNNode) {
        if root.childNode(withName: "htADHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADHGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softLentilRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addADHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htADHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADHButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softLentilRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addADHStone(on root: SCNNode) {
        if root.childNode(withName: "htADHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADHStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softLentilRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addADHSoil(on root: SCNNode) {
        if root.childNode(withName: "htADHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADHSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLentilRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addADHCloth(on root: SCNNode) {
        if root.childNode(withName: "htADHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADHCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLentilRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addADHBase(on root: SCNNode) {
        if root.childNode(withName: "htADHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADHBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLentilRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addADHShadow(on root: SCNNode) {
        if root.childNode(withName: "htADHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADHShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLentilRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLentilRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
