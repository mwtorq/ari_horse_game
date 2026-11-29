import SceneKit
import UIKit

/// Soft HT SoftBoltSnapMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBoltSnapMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCOPBlooms(on: root)
        addCOPStems(on: root)
        addCOPLeaves(on: root)
        addCOPBees(on: root)
        addCOPDew(on: root)
        addCOPGrass(on: root)
        addCOPButterfly(on: root)
        addCOPStone(on: root)
        addCOPSoil(on: root)
        addCOPCloth(on: root)
        addCOPBase(on: root)
        addCOPShadow(on: root)
        polishSoftBoltSnapMossCrestMaterials(on: root)
    }

    private static func addCOPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCOPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOPBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBoltSnapMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCOPStems(on root: SCNNode) {
        if root.childNode(withName: "htCOPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOPStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBoltSnapMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCOPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCOPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOPLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBoltSnapMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCOPBees(on root: SCNNode) {
        if root.childNode(withName: "htCOPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOPBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBoltSnapMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCOPDew(on root: SCNNode) {
        if root.childNode(withName: "htCOPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOPDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBoltSnapMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCOPGrass(on root: SCNNode) {
        if root.childNode(withName: "htCOPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOPGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBoltSnapMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCOPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCOPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOPButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBoltSnapMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCOPStone(on root: SCNNode) {
        if root.childNode(withName: "htCOPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOPStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBoltSnapMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCOPSoil(on root: SCNNode) {
        if root.childNode(withName: "htCOPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOPSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBoltSnapMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCOPCloth(on root: SCNNode) {
        if root.childNode(withName: "htCOPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOPCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBoltSnapMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCOPBase(on root: SCNNode) {
        if root.childNode(withName: "htCOPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOPBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBoltSnapMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCOPShadow(on root: SCNNode) {
        if root.childNode(withName: "htCOPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOPShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBoltSnapMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBoltSnapMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
