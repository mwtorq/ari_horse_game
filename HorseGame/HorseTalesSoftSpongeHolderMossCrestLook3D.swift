import SceneKit
import UIKit

/// Soft HT SoftSpongeHolderMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpongeHolderMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDYPBlooms(on: root)
        addDYPStems(on: root)
        addDYPLeaves(on: root)
        addDYPBees(on: root)
        addDYPDew(on: root)
        addDYPGrass(on: root)
        addDYPButterfly(on: root)
        addDYPStone(on: root)
        addDYPSoil(on: root)
        addDYPCloth(on: root)
        addDYPBase(on: root)
        addDYPShadow(on: root)
        polishSoftSpongeHolderMossCrestMaterials(on: root)
    }

    private static func addDYPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDYPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYPBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpongeHolderMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDYPStems(on root: SCNNode) {
        if root.childNode(withName: "htDYPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYPStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpongeHolderMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDYPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDYPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYPLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpongeHolderMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDYPBees(on root: SCNNode) {
        if root.childNode(withName: "htDYPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYPBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpongeHolderMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDYPDew(on root: SCNNode) {
        if root.childNode(withName: "htDYPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYPDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpongeHolderMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDYPGrass(on root: SCNNode) {
        if root.childNode(withName: "htDYPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYPGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpongeHolderMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDYPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDYPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYPButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpongeHolderMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDYPStone(on root: SCNNode) {
        if root.childNode(withName: "htDYPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYPStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpongeHolderMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDYPSoil(on root: SCNNode) {
        if root.childNode(withName: "htDYPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYPSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSpongeHolderMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDYPCloth(on root: SCNNode) {
        if root.childNode(withName: "htDYPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYPCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSpongeHolderMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDYPBase(on root: SCNNode) {
        if root.childNode(withName: "htDYPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYPBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSpongeHolderMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDYPShadow(on root: SCNNode) {
        if root.childNode(withName: "htDYPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYPShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSpongeHolderMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpongeHolderMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
