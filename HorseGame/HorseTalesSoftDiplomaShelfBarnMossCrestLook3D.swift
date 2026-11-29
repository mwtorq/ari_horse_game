import SceneKit
import UIKit

/// Soft HT SoftDiplomaShelfBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDiplomaShelfBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJNZBlooms(on: root)
        addJNZStems(on: root)
        addJNZLeaves(on: root)
        addJNZBees(on: root)
        addJNZDew(on: root)
        addJNZGrass(on: root)
        addJNZButterfly(on: root)
        addJNZStone(on: root)
        addJNZSoil(on: root)
        addJNZCloth(on: root)
        addJNZBase(on: root)
        addJNZShadow(on: root)
        polishSoftDiplomaShelfBarnMossCrestMaterials(on: root)
    }

    private static func addJNZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJNZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNZBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softDiplomaShelfBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJNZStems(on root: SCNNode) {
        if root.childNode(withName: "htJNZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNZStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softDiplomaShelfBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJNZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJNZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNZLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softDiplomaShelfBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJNZBees(on root: SCNNode) {
        if root.childNode(withName: "htJNZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNZBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softDiplomaShelfBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJNZDew(on root: SCNNode) {
        if root.childNode(withName: "htJNZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNZDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softDiplomaShelfBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJNZGrass(on root: SCNNode) {
        if root.childNode(withName: "htJNZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNZGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softDiplomaShelfBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJNZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJNZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNZButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softDiplomaShelfBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJNZStone(on root: SCNNode) {
        if root.childNode(withName: "htJNZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNZStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softDiplomaShelfBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJNZSoil(on root: SCNNode) {
        if root.childNode(withName: "htJNZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNZSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDiplomaShelfBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJNZCloth(on root: SCNNode) {
        if root.childNode(withName: "htJNZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNZCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDiplomaShelfBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJNZBase(on root: SCNNode) {
        if root.childNode(withName: "htJNZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNZBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDiplomaShelfBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJNZShadow(on root: SCNNode) {
        if root.childNode(withName: "htJNZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNZShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDiplomaShelfBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDiplomaShelfBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
