import SceneKit
import UIKit

/// Soft HT SoftOilstoneMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOilstoneMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCEOBlooms(on: root)
        addCEOStems(on: root)
        addCEOLeaves(on: root)
        addCEOBees(on: root)
        addCEODew(on: root)
        addCEOGrass(on: root)
        addCEOButterfly(on: root)
        addCEOStone(on: root)
        addCEOSoil(on: root)
        addCEOCloth(on: root)
        addCEOBase(on: root)
        addCEOShadow(on: root)
        polishSoftOilstoneMossCrestMaterials(on: root)
    }

    private static func addCEOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCEOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEOBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softOilstoneMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCEOStems(on root: SCNNode) {
        if root.childNode(withName: "htCEOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEOStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softOilstoneMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCEOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCEOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEOLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softOilstoneMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCEOBees(on root: SCNNode) {
        if root.childNode(withName: "htCEOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEOBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softOilstoneMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCEODew(on root: SCNNode) {
        if root.childNode(withName: "htCEODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEODew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softOilstoneMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCEOGrass(on root: SCNNode) {
        if root.childNode(withName: "htCEOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEOGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softOilstoneMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCEOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCEOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEOButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softOilstoneMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCEOStone(on root: SCNNode) {
        if root.childNode(withName: "htCEOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEOStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softOilstoneMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCEOSoil(on root: SCNNode) {
        if root.childNode(withName: "htCEOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEOSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softOilstoneMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCEOCloth(on root: SCNNode) {
        if root.childNode(withName: "htCEOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEOCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softOilstoneMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCEOBase(on root: SCNNode) {
        if root.childNode(withName: "htCEOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEOBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softOilstoneMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCEOShadow(on root: SCNNode) {
        if root.childNode(withName: "htCEOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEOShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softOilstoneMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOilstoneMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
