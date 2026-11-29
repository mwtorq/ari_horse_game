import SceneKit
import UIKit

/// Soft HT SoftMidnightStillMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMidnightStillMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLasBlooms(on: root)
        addLasStems(on: root)
        addLasLeaves(on: root)
        addLasBees(on: root)
        addLasDew(on: root)
        addLasGrass(on: root)
        addLasButterfly(on: root)
        addLasStone(on: root)
        addLasSoil(on: root)
        addLasCloth(on: root)
        addLasBase(on: root)
        addLasShadow(on: root)
        polishSoftMidnightStillMossCrestMaterials(on: root)
    }

    private static func addLasBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLasBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLasBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softMidnightStillMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLasStems(on root: SCNNode) {
        if root.childNode(withName: "htLasStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLasStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softMidnightStillMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLasLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLasLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLasLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softMidnightStillMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLasBees(on root: SCNNode) {
        if root.childNode(withName: "htLasBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLasBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softMidnightStillMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLasDew(on root: SCNNode) {
        if root.childNode(withName: "htLasDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLasDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softMidnightStillMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLasGrass(on root: SCNNode) {
        if root.childNode(withName: "htLasGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLasGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softMidnightStillMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLasButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLasButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLasButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softMidnightStillMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLasStone(on root: SCNNode) {
        if root.childNode(withName: "htLasStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLasStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softMidnightStillMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLasSoil(on root: SCNNode) {
        if root.childNode(withName: "htLasSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLasSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMidnightStillMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLasCloth(on root: SCNNode) {
        if root.childNode(withName: "htLasCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLasCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMidnightStillMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLasBase(on root: SCNNode) {
        if root.childNode(withName: "htLasBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLasBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMidnightStillMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLasShadow(on root: SCNNode) {
        if root.childNode(withName: "htLasShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLasShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMidnightStillMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMidnightStillMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
