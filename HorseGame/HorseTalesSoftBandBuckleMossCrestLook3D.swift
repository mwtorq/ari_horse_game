import SceneKit
import UIKit

/// Soft HT SoftBandBuckleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBandBuckleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKMYBlooms(on: root)
        addKMYStems(on: root)
        addKMYLeaves(on: root)
        addKMYBees(on: root)
        addKMYDew(on: root)
        addKMYGrass(on: root)
        addKMYButterfly(on: root)
        addKMYStone(on: root)
        addKMYSoil(on: root)
        addKMYCloth(on: root)
        addKMYBase(on: root)
        addKMYShadow(on: root)
        polishSoftBandBuckleMossCrestMaterials(on: root)
    }

    private static func addKMYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKMYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMYBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBandBuckleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKMYStems(on root: SCNNode) {
        if root.childNode(withName: "htKMYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMYStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBandBuckleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKMYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKMYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMYLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBandBuckleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKMYBees(on root: SCNNode) {
        if root.childNode(withName: "htKMYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMYBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBandBuckleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKMYDew(on root: SCNNode) {
        if root.childNode(withName: "htKMYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMYDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBandBuckleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKMYGrass(on root: SCNNode) {
        if root.childNode(withName: "htKMYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMYGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBandBuckleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKMYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKMYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMYButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBandBuckleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKMYStone(on root: SCNNode) {
        if root.childNode(withName: "htKMYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMYStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBandBuckleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKMYSoil(on root: SCNNode) {
        if root.childNode(withName: "htKMYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMYSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBandBuckleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKMYCloth(on root: SCNNode) {
        if root.childNode(withName: "htKMYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMYCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBandBuckleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKMYBase(on root: SCNNode) {
        if root.childNode(withName: "htKMYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMYBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBandBuckleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKMYShadow(on root: SCNNode) {
        if root.childNode(withName: "htKMYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMYShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBandBuckleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBandBuckleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
