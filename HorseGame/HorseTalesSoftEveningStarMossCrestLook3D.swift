import SceneKit
import UIKit

/// Soft HT SoftEveningStarMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEveningStarMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJhuBlooms(on: root)
        addJhuStems(on: root)
        addJhuLeaves(on: root)
        addJhuBees(on: root)
        addJhuDew(on: root)
        addJhuGrass(on: root)
        addJhuButterfly(on: root)
        addJhuStone(on: root)
        addJhuSoil(on: root)
        addJhuCloth(on: root)
        addJhuBase(on: root)
        addJhuShadow(on: root)
        polishSoftEveningStarMossCrestMaterials(on: root)
    }

    private static func addJhuBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJhuBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJhuBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softEveningStarMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJhuStems(on root: SCNNode) {
        if root.childNode(withName: "htJhuStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJhuStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softEveningStarMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJhuLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJhuLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJhuLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softEveningStarMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJhuBees(on root: SCNNode) {
        if root.childNode(withName: "htJhuBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJhuBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softEveningStarMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJhuDew(on root: SCNNode) {
        if root.childNode(withName: "htJhuDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJhuDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softEveningStarMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJhuGrass(on root: SCNNode) {
        if root.childNode(withName: "htJhuGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJhuGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softEveningStarMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJhuButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJhuButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJhuButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softEveningStarMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJhuStone(on root: SCNNode) {
        if root.childNode(withName: "htJhuStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJhuStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softEveningStarMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJhuSoil(on root: SCNNode) {
        if root.childNode(withName: "htJhuSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJhuSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEveningStarMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJhuCloth(on root: SCNNode) {
        if root.childNode(withName: "htJhuCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJhuCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEveningStarMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJhuBase(on root: SCNNode) {
        if root.childNode(withName: "htJhuBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJhuBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEveningStarMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJhuShadow(on root: SCNNode) {
        if root.childNode(withName: "htJhuShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJhuShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEveningStarMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEveningStarMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
