import SceneKit
import UIKit

/// Soft HT SoftWashRackPostMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWashRackPostMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHFPBlooms(on: root)
        addHFPStems(on: root)
        addHFPLeaves(on: root)
        addHFPBees(on: root)
        addHFPDew(on: root)
        addHFPGrass(on: root)
        addHFPButterfly(on: root)
        addHFPStone(on: root)
        addHFPSoil(on: root)
        addHFPCloth(on: root)
        addHFPBase(on: root)
        addHFPShadow(on: root)
        polishSoftWashRackPostMossCrestMaterials(on: root)
    }

    private static func addHFPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHFPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFPBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softWashRackPostMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHFPStems(on root: SCNNode) {
        if root.childNode(withName: "htHFPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFPStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softWashRackPostMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHFPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHFPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFPLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softWashRackPostMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHFPBees(on root: SCNNode) {
        if root.childNode(withName: "htHFPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFPBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softWashRackPostMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHFPDew(on root: SCNNode) {
        if root.childNode(withName: "htHFPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFPDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softWashRackPostMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHFPGrass(on root: SCNNode) {
        if root.childNode(withName: "htHFPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFPGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softWashRackPostMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHFPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHFPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFPButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softWashRackPostMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHFPStone(on root: SCNNode) {
        if root.childNode(withName: "htHFPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFPStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softWashRackPostMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHFPSoil(on root: SCNNode) {
        if root.childNode(withName: "htHFPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFPSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWashRackPostMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHFPCloth(on root: SCNNode) {
        if root.childNode(withName: "htHFPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFPCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWashRackPostMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHFPBase(on root: SCNNode) {
        if root.childNode(withName: "htHFPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFPBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWashRackPostMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHFPShadow(on root: SCNNode) {
        if root.childNode(withName: "htHFPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFPShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWashRackPostMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWashRackPostMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
