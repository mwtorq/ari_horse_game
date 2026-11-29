import SceneKit
import UIKit

/// Soft HT SoftFenderCoverPaintMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFenderCoverPaintMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addERPBlooms(on: root)
        addERPStems(on: root)
        addERPLeaves(on: root)
        addERPBees(on: root)
        addERPDew(on: root)
        addERPGrass(on: root)
        addERPButterfly(on: root)
        addERPStone(on: root)
        addERPSoil(on: root)
        addERPCloth(on: root)
        addERPBase(on: root)
        addERPShadow(on: root)
        polishSoftFenderCoverPaintMossCrestMaterials(on: root)
    }

    private static func addERPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htERPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERPBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softFenderCoverPaintMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addERPStems(on root: SCNNode) {
        if root.childNode(withName: "htERPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERPStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softFenderCoverPaintMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addERPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htERPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERPLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softFenderCoverPaintMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addERPBees(on root: SCNNode) {
        if root.childNode(withName: "htERPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERPBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softFenderCoverPaintMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addERPDew(on root: SCNNode) {
        if root.childNode(withName: "htERPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERPDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softFenderCoverPaintMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addERPGrass(on root: SCNNode) {
        if root.childNode(withName: "htERPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERPGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softFenderCoverPaintMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addERPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htERPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERPButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softFenderCoverPaintMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addERPStone(on root: SCNNode) {
        if root.childNode(withName: "htERPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERPStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softFenderCoverPaintMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addERPSoil(on root: SCNNode) {
        if root.childNode(withName: "htERPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERPSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFenderCoverPaintMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addERPCloth(on root: SCNNode) {
        if root.childNode(withName: "htERPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERPCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFenderCoverPaintMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addERPBase(on root: SCNNode) {
        if root.childNode(withName: "htERPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERPBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFenderCoverPaintMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addERPShadow(on root: SCNNode) {
        if root.childNode(withName: "htERPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERPShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFenderCoverPaintMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFenderCoverPaintMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
