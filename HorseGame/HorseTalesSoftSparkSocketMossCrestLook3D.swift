import SceneKit
import UIKit

/// Soft HT SoftSparkSocketMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSparkSocketMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCVPBlooms(on: root)
        addCVPStems(on: root)
        addCVPLeaves(on: root)
        addCVPBees(on: root)
        addCVPDew(on: root)
        addCVPGrass(on: root)
        addCVPButterfly(on: root)
        addCVPStone(on: root)
        addCVPSoil(on: root)
        addCVPCloth(on: root)
        addCVPBase(on: root)
        addCVPShadow(on: root)
        polishSoftSparkSocketMossCrestMaterials(on: root)
    }

    private static func addCVPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCVPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVPBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSparkSocketMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCVPStems(on root: SCNNode) {
        if root.childNode(withName: "htCVPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVPStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSparkSocketMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCVPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCVPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVPLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSparkSocketMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCVPBees(on root: SCNNode) {
        if root.childNode(withName: "htCVPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVPBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSparkSocketMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCVPDew(on root: SCNNode) {
        if root.childNode(withName: "htCVPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVPDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSparkSocketMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCVPGrass(on root: SCNNode) {
        if root.childNode(withName: "htCVPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVPGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSparkSocketMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCVPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCVPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVPButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSparkSocketMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCVPStone(on root: SCNNode) {
        if root.childNode(withName: "htCVPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVPStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSparkSocketMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCVPSoil(on root: SCNNode) {
        if root.childNode(withName: "htCVPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVPSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSparkSocketMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCVPCloth(on root: SCNNode) {
        if root.childNode(withName: "htCVPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVPCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSparkSocketMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCVPBase(on root: SCNNode) {
        if root.childNode(withName: "htCVPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVPBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSparkSocketMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCVPShadow(on root: SCNNode) {
        if root.childNode(withName: "htCVPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVPShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSparkSocketMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSparkSocketMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
