import SceneKit
import UIKit

/// Soft HT SoftCapGoldBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCapGoldBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJWABlooms(on: root)
        addJWAStems(on: root)
        addJWALeaves(on: root)
        addJWABees(on: root)
        addJWADew(on: root)
        addJWAGrass(on: root)
        addJWAButterfly(on: root)
        addJWAStone(on: root)
        addJWASoil(on: root)
        addJWACloth(on: root)
        addJWABase(on: root)
        addJWAShadow(on: root)
        polishSoftCapGoldBarnMossCrestMaterials(on: root)
    }

    private static func addJWABlooms(on root: SCNNode) {
        if root.childNode(withName: "htJWABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWABlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCapGoldBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJWAStems(on root: SCNNode) {
        if root.childNode(withName: "htJWAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWAStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCapGoldBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJWALeaves(on root: SCNNode) {
        if root.childNode(withName: "htJWALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWALeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCapGoldBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJWABees(on root: SCNNode) {
        if root.childNode(withName: "htJWABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWABees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCapGoldBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJWADew(on root: SCNNode) {
        if root.childNode(withName: "htJWADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWADew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCapGoldBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJWAGrass(on root: SCNNode) {
        if root.childNode(withName: "htJWAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWAGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCapGoldBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJWAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJWAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWAButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCapGoldBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJWAStone(on root: SCNNode) {
        if root.childNode(withName: "htJWAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWAStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCapGoldBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJWASoil(on root: SCNNode) {
        if root.childNode(withName: "htJWASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWASoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCapGoldBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJWACloth(on root: SCNNode) {
        if root.childNode(withName: "htJWACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWACloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCapGoldBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJWABase(on root: SCNNode) {
        if root.childNode(withName: "htJWABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWABase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCapGoldBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJWAShadow(on root: SCNNode) {
        if root.childNode(withName: "htJWAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWAShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCapGoldBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCapGoldBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
