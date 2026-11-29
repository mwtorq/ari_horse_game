import SceneKit
import UIKit

/// Soft HT SoftWreathDryBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWreathDryBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJFPBlooms(on: root)
        addJFPStems(on: root)
        addJFPLeaves(on: root)
        addJFPBees(on: root)
        addJFPDew(on: root)
        addJFPGrass(on: root)
        addJFPButterfly(on: root)
        addJFPStone(on: root)
        addJFPSoil(on: root)
        addJFPCloth(on: root)
        addJFPBase(on: root)
        addJFPShadow(on: root)
        polishSoftWreathDryBarnMossCrestMaterials(on: root)
    }

    private static func addJFPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJFPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFPBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softWreathDryBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJFPStems(on root: SCNNode) {
        if root.childNode(withName: "htJFPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFPStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softWreathDryBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJFPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJFPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFPLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softWreathDryBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJFPBees(on root: SCNNode) {
        if root.childNode(withName: "htJFPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFPBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softWreathDryBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJFPDew(on root: SCNNode) {
        if root.childNode(withName: "htJFPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFPDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softWreathDryBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJFPGrass(on root: SCNNode) {
        if root.childNode(withName: "htJFPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFPGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softWreathDryBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJFPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJFPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFPButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softWreathDryBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJFPStone(on root: SCNNode) {
        if root.childNode(withName: "htJFPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFPStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softWreathDryBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJFPSoil(on root: SCNNode) {
        if root.childNode(withName: "htJFPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFPSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWreathDryBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJFPCloth(on root: SCNNode) {
        if root.childNode(withName: "htJFPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFPCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWreathDryBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJFPBase(on root: SCNNode) {
        if root.childNode(withName: "htJFPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFPBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWreathDryBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJFPShadow(on root: SCNNode) {
        if root.childNode(withName: "htJFPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFPShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWreathDryBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWreathDryBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
