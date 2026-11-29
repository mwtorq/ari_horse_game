import SceneKit
import UIKit

/// Soft HT SoftHummingbirdMothMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHummingbirdMothMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJvmBlooms(on: root)
        addJvmStems(on: root)
        addJvmLeaves(on: root)
        addJvmBees(on: root)
        addJvmDew(on: root)
        addJvmGrass(on: root)
        addJvmButterfly(on: root)
        addJvmStone(on: root)
        addJvmSoil(on: root)
        addJvmCloth(on: root)
        addJvmBase(on: root)
        addJvmShadow(on: root)
        polishSoftHummingbirdMothMossCrestMaterials(on: root)
    }

    private static func addJvmBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJvmBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJvmBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softHummingbirdMothMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJvmStems(on root: SCNNode) {
        if root.childNode(withName: "htJvmStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJvmStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softHummingbirdMothMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJvmLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJvmLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJvmLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softHummingbirdMothMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJvmBees(on root: SCNNode) {
        if root.childNode(withName: "htJvmBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJvmBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softHummingbirdMothMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJvmDew(on root: SCNNode) {
        if root.childNode(withName: "htJvmDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJvmDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softHummingbirdMothMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJvmGrass(on root: SCNNode) {
        if root.childNode(withName: "htJvmGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJvmGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softHummingbirdMothMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJvmButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJvmButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJvmButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softHummingbirdMothMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJvmStone(on root: SCNNode) {
        if root.childNode(withName: "htJvmStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJvmStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softHummingbirdMothMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJvmSoil(on root: SCNNode) {
        if root.childNode(withName: "htJvmSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJvmSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHummingbirdMothMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJvmCloth(on root: SCNNode) {
        if root.childNode(withName: "htJvmCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJvmCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHummingbirdMothMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJvmBase(on root: SCNNode) {
        if root.childNode(withName: "htJvmBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJvmBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHummingbirdMothMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJvmShadow(on root: SCNNode) {
        if root.childNode(withName: "htJvmShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJvmShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHummingbirdMothMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHummingbirdMothMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
