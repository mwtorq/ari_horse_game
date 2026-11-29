import SceneKit
import UIKit

/// Soft HT SoftBitGagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBitGagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHYYBlooms(on: root)
        addHYYStems(on: root)
        addHYYLeaves(on: root)
        addHYYBees(on: root)
        addHYYDew(on: root)
        addHYYGrass(on: root)
        addHYYButterfly(on: root)
        addHYYStone(on: root)
        addHYYSoil(on: root)
        addHYYCloth(on: root)
        addHYYBase(on: root)
        addHYYShadow(on: root)
        polishSoftBitGagBarnMossCrestMaterials(on: root)
    }

    private static func addHYYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHYYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYYBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBitGagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHYYStems(on root: SCNNode) {
        if root.childNode(withName: "htHYYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYYStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBitGagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHYYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHYYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYYLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBitGagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHYYBees(on root: SCNNode) {
        if root.childNode(withName: "htHYYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYYBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBitGagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHYYDew(on root: SCNNode) {
        if root.childNode(withName: "htHYYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYYDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBitGagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHYYGrass(on root: SCNNode) {
        if root.childNode(withName: "htHYYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYYGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBitGagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHYYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHYYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYYButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBitGagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHYYStone(on root: SCNNode) {
        if root.childNode(withName: "htHYYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYYStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBitGagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHYYSoil(on root: SCNNode) {
        if root.childNode(withName: "htHYYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYYSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBitGagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHYYCloth(on root: SCNNode) {
        if root.childNode(withName: "htHYYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYYCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBitGagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHYYBase(on root: SCNNode) {
        if root.childNode(withName: "htHYYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYYBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBitGagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHYYShadow(on root: SCNNode) {
        if root.childNode(withName: "htHYYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYYShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBitGagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBitGagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
