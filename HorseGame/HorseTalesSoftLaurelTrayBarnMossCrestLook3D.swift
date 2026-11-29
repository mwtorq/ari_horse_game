import SceneKit
import UIKit

/// Soft HT SoftLaurelTrayBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLaurelTrayBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJETBlooms(on: root)
        addJETStems(on: root)
        addJETLeaves(on: root)
        addJETBees(on: root)
        addJETDew(on: root)
        addJETGrass(on: root)
        addJETButterfly(on: root)
        addJETStone(on: root)
        addJETSoil(on: root)
        addJETCloth(on: root)
        addJETBase(on: root)
        addJETShadow(on: root)
        polishSoftLaurelTrayBarnMossCrestMaterials(on: root)
    }

    private static func addJETBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJETBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJETBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softLaurelTrayBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJETStems(on root: SCNNode) {
        if root.childNode(withName: "htJETStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJETStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softLaurelTrayBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJETLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJETLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJETLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softLaurelTrayBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJETBees(on root: SCNNode) {
        if root.childNode(withName: "htJETBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJETBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softLaurelTrayBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJETDew(on root: SCNNode) {
        if root.childNode(withName: "htJETDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJETDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softLaurelTrayBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJETGrass(on root: SCNNode) {
        if root.childNode(withName: "htJETGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJETGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softLaurelTrayBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJETButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJETButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJETButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softLaurelTrayBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJETStone(on root: SCNNode) {
        if root.childNode(withName: "htJETStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJETStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softLaurelTrayBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJETSoil(on root: SCNNode) {
        if root.childNode(withName: "htJETSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJETSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLaurelTrayBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJETCloth(on root: SCNNode) {
        if root.childNode(withName: "htJETCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJETCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLaurelTrayBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJETBase(on root: SCNNode) {
        if root.childNode(withName: "htJETBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJETBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLaurelTrayBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJETShadow(on root: SCNNode) {
        if root.childNode(withName: "htJETShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJETShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLaurelTrayBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLaurelTrayBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
