import SceneKit
import UIKit

/// Soft HT SoftLimeSpreaderMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLimeSpreaderMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCARBlooms(on: root)
        addCARStems(on: root)
        addCARLeaves(on: root)
        addCARBees(on: root)
        addCARDew(on: root)
        addCARGrass(on: root)
        addCARButterfly(on: root)
        addCARStone(on: root)
        addCARSoil(on: root)
        addCARCloth(on: root)
        addCARBase(on: root)
        addCARShadow(on: root)
        polishSoftLimeSpreaderMossCrestMaterials(on: root)
    }

    private static func addCARBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCARBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCARBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softLimeSpreaderMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCARStems(on root: SCNNode) {
        if root.childNode(withName: "htCARStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCARStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softLimeSpreaderMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCARLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCARLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCARLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softLimeSpreaderMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCARBees(on root: SCNNode) {
        if root.childNode(withName: "htCARBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCARBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softLimeSpreaderMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCARDew(on root: SCNNode) {
        if root.childNode(withName: "htCARDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCARDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softLimeSpreaderMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCARGrass(on root: SCNNode) {
        if root.childNode(withName: "htCARGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCARGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softLimeSpreaderMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCARButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCARButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCARButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softLimeSpreaderMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCARStone(on root: SCNNode) {
        if root.childNode(withName: "htCARStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCARStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softLimeSpreaderMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCARSoil(on root: SCNNode) {
        if root.childNode(withName: "htCARSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCARSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLimeSpreaderMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCARCloth(on root: SCNNode) {
        if root.childNode(withName: "htCARCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCARCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLimeSpreaderMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCARBase(on root: SCNNode) {
        if root.childNode(withName: "htCARBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCARBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLimeSpreaderMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCARShadow(on root: SCNNode) {
        if root.childNode(withName: "htCARShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCARShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLimeSpreaderMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLimeSpreaderMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
