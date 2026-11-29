import SceneKit
import UIKit

/// Soft HT SoftBadgeBagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBadgeBagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJMLBlooms(on: root)
        addJMLStems(on: root)
        addJMLLeaves(on: root)
        addJMLBees(on: root)
        addJMLDew(on: root)
        addJMLGrass(on: root)
        addJMLButterfly(on: root)
        addJMLStone(on: root)
        addJMLSoil(on: root)
        addJMLCloth(on: root)
        addJMLBase(on: root)
        addJMLShadow(on: root)
        polishSoftBadgeBagBarnMossCrestMaterials(on: root)
    }

    private static func addJMLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJMLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMLBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softBadgeBagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJMLStems(on root: SCNNode) {
        if root.childNode(withName: "htJMLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMLStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softBadgeBagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJMLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJMLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMLLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softBadgeBagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJMLBees(on root: SCNNode) {
        if root.childNode(withName: "htJMLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMLBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softBadgeBagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJMLDew(on root: SCNNode) {
        if root.childNode(withName: "htJMLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMLDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softBadgeBagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJMLGrass(on root: SCNNode) {
        if root.childNode(withName: "htJMLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMLGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softBadgeBagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJMLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJMLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMLButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softBadgeBagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJMLStone(on root: SCNNode) {
        if root.childNode(withName: "htJMLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMLStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softBadgeBagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJMLSoil(on root: SCNNode) {
        if root.childNode(withName: "htJMLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMLSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBadgeBagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJMLCloth(on root: SCNNode) {
        if root.childNode(withName: "htJMLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMLCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBadgeBagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJMLBase(on root: SCNNode) {
        if root.childNode(withName: "htJMLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMLBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBadgeBagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJMLShadow(on root: SCNNode) {
        if root.childNode(withName: "htJMLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMLShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBadgeBagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBadgeBagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
