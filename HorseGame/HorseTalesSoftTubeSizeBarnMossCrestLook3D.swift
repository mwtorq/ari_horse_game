import SceneKit
import UIKit

/// Soft HT SoftTubeSizeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTubeSizeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJRPBlooms(on: root)
        addJRPStems(on: root)
        addJRPLeaves(on: root)
        addJRPBees(on: root)
        addJRPDew(on: root)
        addJRPGrass(on: root)
        addJRPButterfly(on: root)
        addJRPStone(on: root)
        addJRPSoil(on: root)
        addJRPCloth(on: root)
        addJRPBase(on: root)
        addJRPShadow(on: root)
        polishSoftTubeSizeBarnMossCrestMaterials(on: root)
    }

    private static func addJRPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJRPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRPBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softTubeSizeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJRPStems(on root: SCNNode) {
        if root.childNode(withName: "htJRPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRPStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softTubeSizeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJRPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJRPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRPLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softTubeSizeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJRPBees(on root: SCNNode) {
        if root.childNode(withName: "htJRPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRPBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softTubeSizeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJRPDew(on root: SCNNode) {
        if root.childNode(withName: "htJRPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRPDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softTubeSizeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJRPGrass(on root: SCNNode) {
        if root.childNode(withName: "htJRPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRPGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softTubeSizeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJRPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJRPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRPButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softTubeSizeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJRPStone(on root: SCNNode) {
        if root.childNode(withName: "htJRPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRPStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softTubeSizeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJRPSoil(on root: SCNNode) {
        if root.childNode(withName: "htJRPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRPSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTubeSizeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJRPCloth(on root: SCNNode) {
        if root.childNode(withName: "htJRPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRPCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTubeSizeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJRPBase(on root: SCNNode) {
        if root.childNode(withName: "htJRPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRPBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTubeSizeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJRPShadow(on root: SCNNode) {
        if root.childNode(withName: "htJRPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRPShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTubeSizeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTubeSizeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
