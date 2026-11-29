import SceneKit
import UIKit

/// Soft HT SoftFarrierRaspMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFarrierRaspMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHMPBlooms(on: root)
        addHMPStems(on: root)
        addHMPLeaves(on: root)
        addHMPBees(on: root)
        addHMPDew(on: root)
        addHMPGrass(on: root)
        addHMPButterfly(on: root)
        addHMPStone(on: root)
        addHMPSoil(on: root)
        addHMPCloth(on: root)
        addHMPBase(on: root)
        addHMPShadow(on: root)
        polishSoftFarrierRaspMossCrestMaterials(on: root)
    }

    private static func addHMPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHMPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMPBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softFarrierRaspMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHMPStems(on root: SCNNode) {
        if root.childNode(withName: "htHMPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMPStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softFarrierRaspMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHMPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHMPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMPLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softFarrierRaspMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHMPBees(on root: SCNNode) {
        if root.childNode(withName: "htHMPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMPBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softFarrierRaspMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHMPDew(on root: SCNNode) {
        if root.childNode(withName: "htHMPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMPDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softFarrierRaspMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHMPGrass(on root: SCNNode) {
        if root.childNode(withName: "htHMPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMPGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softFarrierRaspMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHMPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHMPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMPButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softFarrierRaspMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHMPStone(on root: SCNNode) {
        if root.childNode(withName: "htHMPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMPStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softFarrierRaspMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHMPSoil(on root: SCNNode) {
        if root.childNode(withName: "htHMPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMPSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFarrierRaspMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHMPCloth(on root: SCNNode) {
        if root.childNode(withName: "htHMPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMPCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFarrierRaspMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHMPBase(on root: SCNNode) {
        if root.childNode(withName: "htHMPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMPBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFarrierRaspMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHMPShadow(on root: SCNNode) {
        if root.childNode(withName: "htHMPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMPShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFarrierRaspMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFarrierRaspMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
