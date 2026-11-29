import SceneKit
import UIKit

/// Soft HT SoftWreathLoopBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWreathLoopBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJFXBlooms(on: root)
        addJFXStems(on: root)
        addJFXLeaves(on: root)
        addJFXBees(on: root)
        addJFXDew(on: root)
        addJFXGrass(on: root)
        addJFXButterfly(on: root)
        addJFXStone(on: root)
        addJFXSoil(on: root)
        addJFXCloth(on: root)
        addJFXBase(on: root)
        addJFXShadow(on: root)
        polishSoftWreathLoopBarnMossCrestMaterials(on: root)
    }

    private static func addJFXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJFXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFXBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softWreathLoopBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJFXStems(on root: SCNNode) {
        if root.childNode(withName: "htJFXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFXStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softWreathLoopBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJFXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJFXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFXLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softWreathLoopBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJFXBees(on root: SCNNode) {
        if root.childNode(withName: "htJFXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFXBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softWreathLoopBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJFXDew(on root: SCNNode) {
        if root.childNode(withName: "htJFXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFXDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softWreathLoopBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJFXGrass(on root: SCNNode) {
        if root.childNode(withName: "htJFXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFXGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softWreathLoopBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJFXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJFXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFXButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softWreathLoopBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJFXStone(on root: SCNNode) {
        if root.childNode(withName: "htJFXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFXStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softWreathLoopBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJFXSoil(on root: SCNNode) {
        if root.childNode(withName: "htJFXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFXSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWreathLoopBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJFXCloth(on root: SCNNode) {
        if root.childNode(withName: "htJFXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFXCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWreathLoopBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJFXBase(on root: SCNNode) {
        if root.childNode(withName: "htJFXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFXBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWreathLoopBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJFXShadow(on root: SCNNode) {
        if root.childNode(withName: "htJFXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFXShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWreathLoopBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWreathLoopBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
