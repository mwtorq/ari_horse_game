import SceneKit
import UIKit

/// Soft HT SoftInkBagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftInkBagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJLFBlooms(on: root)
        addJLFStems(on: root)
        addJLFLeaves(on: root)
        addJLFBees(on: root)
        addJLFDew(on: root)
        addJLFGrass(on: root)
        addJLFButterfly(on: root)
        addJLFStone(on: root)
        addJLFSoil(on: root)
        addJLFCloth(on: root)
        addJLFBase(on: root)
        addJLFShadow(on: root)
        polishSoftInkBagBarnMossCrestMaterials(on: root)
    }

    private static func addJLFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJLFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLFBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softInkBagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJLFStems(on root: SCNNode) {
        if root.childNode(withName: "htJLFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLFStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softInkBagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJLFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJLFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLFLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softInkBagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJLFBees(on root: SCNNode) {
        if root.childNode(withName: "htJLFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLFBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softInkBagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJLFDew(on root: SCNNode) {
        if root.childNode(withName: "htJLFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLFDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softInkBagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJLFGrass(on root: SCNNode) {
        if root.childNode(withName: "htJLFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLFGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softInkBagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJLFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJLFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLFButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softInkBagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJLFStone(on root: SCNNode) {
        if root.childNode(withName: "htJLFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLFStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softInkBagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJLFSoil(on root: SCNNode) {
        if root.childNode(withName: "htJLFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLFSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softInkBagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJLFCloth(on root: SCNNode) {
        if root.childNode(withName: "htJLFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLFCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softInkBagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJLFBase(on root: SCNNode) {
        if root.childNode(withName: "htJLFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLFBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softInkBagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJLFShadow(on root: SCNNode) {
        if root.childNode(withName: "htJLFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLFShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softInkBagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftInkBagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
