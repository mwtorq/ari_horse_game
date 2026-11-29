import SceneKit
import UIKit

/// Soft HT SoftRushMeadowCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRushMeadowCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRshBlooms(on: root)
        addRshStems(on: root)
        addRshLeaves(on: root)
        addRshBees(on: root)
        addRshDew(on: root)
        addRshGrass(on: root)
        addRshButterfly(on: root)
        addRshStone(on: root)
        addRshSoil(on: root)
        addRshCloth(on: root)
        addRshBase(on: root)
        addRshShadow(on: root)
        polishSoftRushMeadowCrestMaterials(on: root)
    }

    private static func addRshBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRshBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRshBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRushMeadowCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRshStems(on root: SCNNode) {
        if root.childNode(withName: "htRshStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRshStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRushMeadowCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRshLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRshLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRshLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRushMeadowCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRshBees(on root: SCNNode) {
        if root.childNode(withName: "htRshBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRshBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRushMeadowCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRshDew(on root: SCNNode) {
        if root.childNode(withName: "htRshDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRshDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRushMeadowCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRshGrass(on root: SCNNode) {
        if root.childNode(withName: "htRshGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRshGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRushMeadowCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRshButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRshButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRshButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRushMeadowCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRshStone(on root: SCNNode) {
        if root.childNode(withName: "htRshStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRshStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRushMeadowCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRshSoil(on root: SCNNode) {
        if root.childNode(withName: "htRshSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRshSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRushMeadowCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRshCloth(on root: SCNNode) {
        if root.childNode(withName: "htRshCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRshCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRushMeadowCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRshBase(on root: SCNNode) {
        if root.childNode(withName: "htRshBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRshBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRushMeadowCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRshShadow(on root: SCNNode) {
        if root.childNode(withName: "htRshShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRshShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRushMeadowCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRushMeadowCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
