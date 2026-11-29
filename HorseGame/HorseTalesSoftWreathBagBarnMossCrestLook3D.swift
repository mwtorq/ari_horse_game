import SceneKit
import UIKit

/// Soft HT SoftWreathBagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWreathBagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJFBBlooms(on: root)
        addJFBStems(on: root)
        addJFBLeaves(on: root)
        addJFBBees(on: root)
        addJFBDew(on: root)
        addJFBGrass(on: root)
        addJFBButterfly(on: root)
        addJFBStone(on: root)
        addJFBSoil(on: root)
        addJFBCloth(on: root)
        addJFBBase(on: root)
        addJFBShadow(on: root)
        polishSoftWreathBagBarnMossCrestMaterials(on: root)
    }

    private static func addJFBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJFBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFBBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softWreathBagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJFBStems(on root: SCNNode) {
        if root.childNode(withName: "htJFBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFBStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softWreathBagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJFBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJFBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFBLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softWreathBagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJFBBees(on root: SCNNode) {
        if root.childNode(withName: "htJFBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFBBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softWreathBagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJFBDew(on root: SCNNode) {
        if root.childNode(withName: "htJFBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFBDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softWreathBagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJFBGrass(on root: SCNNode) {
        if root.childNode(withName: "htJFBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFBGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softWreathBagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJFBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJFBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFBButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softWreathBagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJFBStone(on root: SCNNode) {
        if root.childNode(withName: "htJFBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFBStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softWreathBagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJFBSoil(on root: SCNNode) {
        if root.childNode(withName: "htJFBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFBSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWreathBagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJFBCloth(on root: SCNNode) {
        if root.childNode(withName: "htJFBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFBCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWreathBagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJFBBase(on root: SCNNode) {
        if root.childNode(withName: "htJFBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFBBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWreathBagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJFBShadow(on root: SCNNode) {
        if root.childNode(withName: "htJFBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFBShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWreathBagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWreathBagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
