import SceneKit
import UIKit

/// Soft HT SoftCupTrayBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCupTrayBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJDNBlooms(on: root)
        addJDNStems(on: root)
        addJDNLeaves(on: root)
        addJDNBees(on: root)
        addJDNDew(on: root)
        addJDNGrass(on: root)
        addJDNButterfly(on: root)
        addJDNStone(on: root)
        addJDNSoil(on: root)
        addJDNCloth(on: root)
        addJDNBase(on: root)
        addJDNShadow(on: root)
        polishSoftCupTrayBarnMossCrestMaterials(on: root)
    }

    private static func addJDNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJDNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDNBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCupTrayBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJDNStems(on root: SCNNode) {
        if root.childNode(withName: "htJDNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDNStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCupTrayBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJDNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJDNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDNLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCupTrayBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJDNBees(on root: SCNNode) {
        if root.childNode(withName: "htJDNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDNBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCupTrayBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJDNDew(on root: SCNNode) {
        if root.childNode(withName: "htJDNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDNDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCupTrayBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJDNGrass(on root: SCNNode) {
        if root.childNode(withName: "htJDNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDNGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCupTrayBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJDNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJDNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDNButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCupTrayBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJDNStone(on root: SCNNode) {
        if root.childNode(withName: "htJDNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDNStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCupTrayBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJDNSoil(on root: SCNNode) {
        if root.childNode(withName: "htJDNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDNSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCupTrayBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJDNCloth(on root: SCNNode) {
        if root.childNode(withName: "htJDNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDNCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCupTrayBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJDNBase(on root: SCNNode) {
        if root.childNode(withName: "htJDNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDNBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCupTrayBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJDNShadow(on root: SCNNode) {
        if root.childNode(withName: "htJDNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDNShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCupTrayBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCupTrayBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
