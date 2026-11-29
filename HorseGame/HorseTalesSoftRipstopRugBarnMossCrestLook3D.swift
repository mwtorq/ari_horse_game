import SceneKit
import UIKit

/// Soft HT SoftRipstopRugBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRipstopRugBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFHNBlooms(on: root)
        addFHNStems(on: root)
        addFHNLeaves(on: root)
        addFHNBees(on: root)
        addFHNDew(on: root)
        addFHNGrass(on: root)
        addFHNButterfly(on: root)
        addFHNStone(on: root)
        addFHNSoil(on: root)
        addFHNCloth(on: root)
        addFHNBase(on: root)
        addFHNShadow(on: root)
        polishSoftRipstopRugBarnMossCrestMaterials(on: root)
    }

    private static func addFHNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFHNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHNBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softRipstopRugBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFHNStems(on root: SCNNode) {
        if root.childNode(withName: "htFHNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHNStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softRipstopRugBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFHNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFHNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHNLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softRipstopRugBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFHNBees(on root: SCNNode) {
        if root.childNode(withName: "htFHNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHNBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softRipstopRugBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFHNDew(on root: SCNNode) {
        if root.childNode(withName: "htFHNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHNDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softRipstopRugBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFHNGrass(on root: SCNNode) {
        if root.childNode(withName: "htFHNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHNGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softRipstopRugBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFHNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFHNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHNButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softRipstopRugBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFHNStone(on root: SCNNode) {
        if root.childNode(withName: "htFHNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHNStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softRipstopRugBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFHNSoil(on root: SCNNode) {
        if root.childNode(withName: "htFHNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHNSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRipstopRugBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFHNCloth(on root: SCNNode) {
        if root.childNode(withName: "htFHNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHNCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRipstopRugBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFHNBase(on root: SCNNode) {
        if root.childNode(withName: "htFHNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHNBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRipstopRugBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFHNShadow(on root: SCNNode) {
        if root.childNode(withName: "htFHNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHNShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRipstopRugBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRipstopRugBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
