import SceneKit
import UIKit

/// Soft HT SoftRadiolarianMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRadiolarianMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJmjBlooms(on: root)
        addJmjStems(on: root)
        addJmjLeaves(on: root)
        addJmjBees(on: root)
        addJmjDew(on: root)
        addJmjGrass(on: root)
        addJmjButterfly(on: root)
        addJmjStone(on: root)
        addJmjSoil(on: root)
        addJmjCloth(on: root)
        addJmjBase(on: root)
        addJmjShadow(on: root)
        polishSoftRadiolarianMossCrestMaterials(on: root)
    }

    private static func addJmjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJmjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJmjBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softRadiolarianMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJmjStems(on root: SCNNode) {
        if root.childNode(withName: "htJmjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJmjStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softRadiolarianMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJmjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJmjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJmjLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softRadiolarianMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJmjBees(on root: SCNNode) {
        if root.childNode(withName: "htJmjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJmjBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softRadiolarianMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJmjDew(on root: SCNNode) {
        if root.childNode(withName: "htJmjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJmjDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softRadiolarianMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJmjGrass(on root: SCNNode) {
        if root.childNode(withName: "htJmjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJmjGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softRadiolarianMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJmjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJmjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJmjButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softRadiolarianMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJmjStone(on root: SCNNode) {
        if root.childNode(withName: "htJmjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJmjStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softRadiolarianMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJmjSoil(on root: SCNNode) {
        if root.childNode(withName: "htJmjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJmjSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRadiolarianMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJmjCloth(on root: SCNNode) {
        if root.childNode(withName: "htJmjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJmjCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRadiolarianMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJmjBase(on root: SCNNode) {
        if root.childNode(withName: "htJmjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJmjBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRadiolarianMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJmjShadow(on root: SCNNode) {
        if root.childNode(withName: "htJmjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJmjShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRadiolarianMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRadiolarianMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
