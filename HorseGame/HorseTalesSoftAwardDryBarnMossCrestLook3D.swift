import SceneKit
import UIKit

/// Soft HT SoftAwardDryBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAwardDryBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJARBlooms(on: root)
        addJARStems(on: root)
        addJARLeaves(on: root)
        addJARBees(on: root)
        addJARDew(on: root)
        addJARGrass(on: root)
        addJARButterfly(on: root)
        addJARStone(on: root)
        addJARSoil(on: root)
        addJARCloth(on: root)
        addJARBase(on: root)
        addJARShadow(on: root)
        polishSoftAwardDryBarnMossCrestMaterials(on: root)
    }

    private static func addJARBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJARBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJARBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softAwardDryBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJARStems(on root: SCNNode) {
        if root.childNode(withName: "htJARStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJARStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softAwardDryBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJARLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJARLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJARLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softAwardDryBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJARBees(on root: SCNNode) {
        if root.childNode(withName: "htJARBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJARBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softAwardDryBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJARDew(on root: SCNNode) {
        if root.childNode(withName: "htJARDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJARDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softAwardDryBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJARGrass(on root: SCNNode) {
        if root.childNode(withName: "htJARGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJARGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softAwardDryBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJARButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJARButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJARButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softAwardDryBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJARStone(on root: SCNNode) {
        if root.childNode(withName: "htJARStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJARStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softAwardDryBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJARSoil(on root: SCNNode) {
        if root.childNode(withName: "htJARSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJARSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAwardDryBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJARCloth(on root: SCNNode) {
        if root.childNode(withName: "htJARCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJARCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAwardDryBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJARBase(on root: SCNNode) {
        if root.childNode(withName: "htJARBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJARBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAwardDryBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJARShadow(on root: SCNNode) {
        if root.childNode(withName: "htJARShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJARShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAwardDryBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAwardDryBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
