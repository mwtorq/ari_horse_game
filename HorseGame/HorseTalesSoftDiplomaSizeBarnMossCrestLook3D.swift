import SceneKit
import UIKit

/// Soft HT SoftDiplomaSizeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDiplomaSizeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJNXBlooms(on: root)
        addJNXStems(on: root)
        addJNXLeaves(on: root)
        addJNXBees(on: root)
        addJNXDew(on: root)
        addJNXGrass(on: root)
        addJNXButterfly(on: root)
        addJNXStone(on: root)
        addJNXSoil(on: root)
        addJNXCloth(on: root)
        addJNXBase(on: root)
        addJNXShadow(on: root)
        polishSoftDiplomaSizeBarnMossCrestMaterials(on: root)
    }

    private static func addJNXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJNXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNXBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softDiplomaSizeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJNXStems(on root: SCNNode) {
        if root.childNode(withName: "htJNXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNXStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softDiplomaSizeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJNXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJNXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNXLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softDiplomaSizeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJNXBees(on root: SCNNode) {
        if root.childNode(withName: "htJNXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNXBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softDiplomaSizeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJNXDew(on root: SCNNode) {
        if root.childNode(withName: "htJNXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNXDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softDiplomaSizeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJNXGrass(on root: SCNNode) {
        if root.childNode(withName: "htJNXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNXGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softDiplomaSizeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJNXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJNXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNXButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softDiplomaSizeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJNXStone(on root: SCNNode) {
        if root.childNode(withName: "htJNXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNXStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softDiplomaSizeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJNXSoil(on root: SCNNode) {
        if root.childNode(withName: "htJNXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNXSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDiplomaSizeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJNXCloth(on root: SCNNode) {
        if root.childNode(withName: "htJNXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNXCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDiplomaSizeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJNXBase(on root: SCNNode) {
        if root.childNode(withName: "htJNXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNXBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDiplomaSizeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJNXShadow(on root: SCNNode) {
        if root.childNode(withName: "htJNXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNXShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDiplomaSizeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDiplomaSizeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
