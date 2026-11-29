import SceneKit
import UIKit

/// Soft HT SoftCampSpurMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCampSpurMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJbmBlooms(on: root)
        addJbmStems(on: root)
        addJbmLeaves(on: root)
        addJbmBees(on: root)
        addJbmDew(on: root)
        addJbmGrass(on: root)
        addJbmButterfly(on: root)
        addJbmStone(on: root)
        addJbmSoil(on: root)
        addJbmCloth(on: root)
        addJbmBase(on: root)
        addJbmShadow(on: root)
        polishSoftCampSpurMossCrestMaterials(on: root)
    }

    private static func addJbmBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJbmBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJbmBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCampSpurMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJbmStems(on root: SCNNode) {
        if root.childNode(withName: "htJbmStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJbmStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCampSpurMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJbmLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJbmLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJbmLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCampSpurMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJbmBees(on root: SCNNode) {
        if root.childNode(withName: "htJbmBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJbmBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCampSpurMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJbmDew(on root: SCNNode) {
        if root.childNode(withName: "htJbmDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJbmDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCampSpurMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJbmGrass(on root: SCNNode) {
        if root.childNode(withName: "htJbmGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJbmGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCampSpurMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJbmButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJbmButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJbmButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCampSpurMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJbmStone(on root: SCNNode) {
        if root.childNode(withName: "htJbmStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJbmStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCampSpurMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJbmSoil(on root: SCNNode) {
        if root.childNode(withName: "htJbmSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJbmSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCampSpurMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJbmCloth(on root: SCNNode) {
        if root.childNode(withName: "htJbmCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJbmCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCampSpurMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJbmBase(on root: SCNNode) {
        if root.childNode(withName: "htJbmBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJbmBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCampSpurMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJbmShadow(on root: SCNNode) {
        if root.childNode(withName: "htJbmShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJbmShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCampSpurMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCampSpurMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
